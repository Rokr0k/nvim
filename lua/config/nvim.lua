vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.colorcolumn = "80"

if
  vim.fn.has "win64" == 1
  or vim.fn.has "win32" == 1
  or vim.fn.has "win16" == 1
then
  vim.opt.shell = "powershell"
end
