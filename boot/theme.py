#!/usr/bin/python3 -I
"""Opt-in Rosé Pine colors for this CachyOS Limine + Plymouth installation."""
import argparse
from datetime import datetime
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

THEMES = Path("/usr/share/plymouth/themes")
NAME = "rose-pine-local"
THEME = THEMES / NAME / (NAME + ".plymouth")
PLYMOUTH = Path("/etc/plymouth/plymouthd.conf")
LIMINE = Path("/boot/limine.conf")
BACKUP = Path("/var/backups/rose-pine-boot/active")
COLORS = {
    "term_background": "00191724",
    "term_foreground": "e0def4",
    "term_background_bright": "403d52",
    "term_foreground_bright": "ebbcba",
    "term_palette": "26233a;eb6f92;31748f;f6c177;9ccfd8;c4a7e7;ebbcba;e0def4",
    "term_palette_bright": "6e6a86;eb6f92;9ccfd8;f6c177;9ccfd8;c4a7e7;ebbcba;e0def4",
}


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def splash():
    # Use the installed spinner assets and keep its password and update dialogs.
    source = (THEMES / "spinner/spinner.plymouth").read_text()
    require("ModuleName=two-step" in source, "Unexpected Plymouth spinner module")
    source = "[Plymouth Theme]\nName=Rosé Pine\n" + source[source.index("ModuleName="):]
    for key, value in {
        "BackgroundStartColor": "0x191724", "BackgroundEndColor": "0x26233a",
        "ProgressBarBackgroundColor": "0x403d52", "ProgressBarForegroundColor": "0xebbcba",
        "ImageDir": str(THEMES / "spinner"),
    }.items():
        source, count = re.subn(rf"(?m)^{key}=.*$", f"{key}={value}", source)
        require(count == 1, f"Unexpected spinner setting {key}")
    return source.encode()


def palette(data, original=None):
    """Only edit global terminal colors. Never reuse an old boot menu."""
    text = data.decode()
    entry = re.search(r"(?m)^[ \t]*/", text)
    require(entry, "Missing Limine menu")
    header, entries = text[:entry.start()], text[entry.start():]
    newline = "\r\n" if "\r\n" in header else "\n"
    for key, color in COLORS.items():
        pattern = re.compile(rf"(?im)^[ \t]*{key}[ \t]*:[^\n]*\n")
        matches = pattern.findall(header)
        require(len(matches) <= 1, f"Duplicate global {key}")
        if original is None:
            line = f"{key}: {color}{newline}"
        else:
            # Undo only our own values, retaining subsequent edits.
            if not matches or matches[0].split(":", 1)[1].strip().lower() != color:
                continue
            old_header = re.split(r"(?m)^[ \t]*/", original.decode(), maxsplit=1)[0]
            line = next(iter(pattern.findall(old_header)), "")
        if matches:
            header = pattern.sub(lambda _: line, header, count=1)
        else:
            header += line
    return (header + entries).encode()


def replace(path, data):
    """Stage writes on the target filesystem, then swap the complete file."""
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as tmp:
        staged = Path(tmp.name)
        try:
            tmp.write(data)
            tmp.flush()
            os.fsync(tmp.fileno())
            if path.parent != LIMINE.parent:
                os.chmod(staged, path.stat().st_mode & 0o777 if path.exists() else 0o644)
            os.replace(staged, path)
        finally:
            staged.unlink(missing_ok=True)


def check_system():
    require(os.geteuid() == 0, "Run the boot helper with sudo to access /boot")
    require(not Path("/var/lib/pacman/db.lck").exists(), "Wait for pacman to finish")
    require(os.path.ismount("/boot") and LIMINE.is_file(), "Expected a mounted /boot with limine.conf")
    require(not any(Path("/boot/boot").glob("**/limine.conf")) and
            not any(Path("/boot/EFI").glob("*/limine.conf", case_sensitive=False)),
            "Another Limine configuration could override /boot/limine.conf")
    require(not LIMINE.is_symlink() and not PLYMOUTH.is_symlink(), "Unexpected config symlink")
    require(shutil.which("limine-mkinitcpio") and Path("/usr/lib/plymouth/two-step.so").is_file(),
            "Missing Limine hook or Plymouth two-step plugin")
    defaults = Path("/etc/default/limine").read_text()
    require(re.search(r'(?m)^ESP_PATH=["\x27]?/boot["\x27]?\s*$', defaults),
            "Unexpected Limine EFI partition")
    require(not re.search(r"(?m)^[^#\n]*ENABLE_ENROLL_LIMINE_CONFIG\s*=", defaults),
            "Review Limine config enrollment manually")
    secure = list(Path("/sys/firmware/efi/efivars").glob("SecureBoot-*"))
    require(len(secure) == 1 and secure[0].read_bytes()[4:] == b"\0",
            "Review Secure Boot and config enrollment manually")
    require(shutil.disk_usage("/boot").free >= 512 * 1024**2, "Low free space on /boot")
    require(re.search(r"(?m)^HOOKS=.*\bplymouth\b", Path("/etc/mkinitcpio.conf").read_text())
            and "splash" in defaults.split(), "Expected a Plymouth hook and splash kernel option")
    require(not (THEMES / "default.plymouth").is_symlink(), "Review legacy Plymouth symlink")
    require(len(re.findall(rb"(?m)^Theme=.+", PLYMOUTH.read_bytes())) == 1,
            "Expected a single current Plymouth theme")
    palette(LIMINE.read_bytes())
    splash()


def rebuild():
    print("Rebuilding the installed kernels with the CachyOS Limine hook…", flush=True)
    subprocess.run(["limine-mkinitcpio"], check=True)
    palette(LIMINE.read_bytes())  # Make sure the regenerated menu is readable.
    os.sync()


def restore():
    previous = (BACKUP / LIMINE.name).read_bytes()
    original = (BACKUP / PLYMOUTH.name).read_bytes()
    current = PLYMOUTH.read_bytes()
    if current != original:
        require(f"Theme={NAME}".encode() in current.splitlines(), "Plymouth theme changed since install")
        old_theme = re.search(rb"(?m)^Theme=.+", original)[0]
        replace(PLYMOUTH, current.replace(f"Theme={NAME}".encode(), old_theme, 1))
    replace(LIMINE, palette(LIMINE.read_bytes(), previous))
    rebuild()
    if THEME.exists() and THEME.read_bytes() == (BACKUP / THEME.name).read_bytes():
        THEME.unlink()
        if not any(THEME.parent.iterdir()):
            THEME.parent.rmdir()
    archive = BACKUP.with_name(datetime.now().strftime("restored-%Y%m%d-%H%M%S-%f"))
    BACKUP.rename(archive)
    print("Original boot colors restored. Backup retained in", archive)


def apply():
    require(not BACKUP.exists() and not THEME.parent.exists(), "Already applied or pending rollback")
    os.umask(0o077)
    BACKUP.parent.mkdir(parents=True, mode=0o700, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=BACKUP.parent) as staging:
        for path in (LIMINE, PLYMOUTH):
            shutil.copyfile(path, Path(staging) / path.name)
        (Path(staging) / THEME.name).write_bytes(splash())
        Path(staging).rename(BACKUP)
    print("Backup saved in", BACKUP, flush=True)
    os.umask(0o022)
    try:
        THEME.parent.mkdir()
        replace(THEME, (BACKUP / THEME.name).read_bytes())
        # Preserve comments and avoid the extra .confe created by this version's sed -ie.
        replace(PLYMOUTH, re.sub(rb"(?m)^Theme=.+", f"Theme={NAME}".encode(), PLYMOUTH.read_bytes()))
        require(subprocess.check_output(["plymouth-set-default-theme"], text=True).strip() == NAME,
                "Failed to select the new theme")
        replace(LIMINE, palette(LIMINE.read_bytes()))
        rebuild()
        require(palette(LIMINE.read_bytes()) == LIMINE.read_bytes(), "Limine hook replaced the palette")
    except (Exception, KeyboardInterrupt):
        print("Apply failed. Attempting to restore the previous theme.", file=sys.stderr)
        restore()
        raise
    print("Boot colors applied. Run this helper with --restore to undo.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    action = parser.add_mutually_exclusive_group(required=True)
    action.add_argument("--check", action="store_true")
    action.add_argument("--apply", action="store_true")
    action.add_argument("--restore", action="store_true")
    args = parser.parse_args()
    os.environ["PATH"] = "/usr/bin:/usr/sbin"
    try:
        check_system()
        if args.apply:
            apply()
        elif args.restore:
            restore()
        else:
            print("Boot preflight passed. No files changed.")
    except (OSError, RuntimeError, ValueError, subprocess.SubprocessError) as exc:
        print("Stopped.", exc, file=sys.stderr)
        if BACKUP.is_dir():
            print("Check the backup in", BACKUP, "and resolve errors before rebooting.", file=sys.stderr)
        sys.exit(1)
