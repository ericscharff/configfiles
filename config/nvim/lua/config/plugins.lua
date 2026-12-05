vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
      vim.system({ 'make' }, { cwd = ev.data.path })
    end
  end,
})

vim.pack.add({
  'https://github.com/ericscharff/vim-diary',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/ericscharff/vim-oberon',
  'https://github.com/rose-pine/neovim',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/christoomey/vim-tmux-navigator',
})

vim.cmd.colorscheme('rose-pine')

if vim.env.CROS_TERM == 'yes' then
  -- ssh-in-a-tab doesn't have nerd fonts, so use minimal fallbacks
  require('lualine').setup({
    options = {
      icons_enabled = false,
      component_separators = {
        left = '>', right = '<'
      },
      section_separators = {
        left = '>', right = '<'
      }
    }
  })
else
  require('lualine').setup()
end

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
