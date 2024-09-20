return {
  'dracula/vim',
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = false
    vim.cmd.colorscheme 'dracula'
  end,
}
