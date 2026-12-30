-- Set leader keys before loading plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core configuration
require("config.options")
vim.cmd.colorscheme("rose-pine")
require("config.keymaps")
require("config.lazy")
