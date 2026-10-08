vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.number = true

vim.cmd('command! W w')
vim.cmd('command! Q q')
vim.cmd('command! WQ wq')
vim.cmd('command! Wq wq')
vim.cmd('command! Qa qa')
vim.cmd('command! Wqa wqa')
vim.cmd('command! WQa wqa')

require("config.lazy")
