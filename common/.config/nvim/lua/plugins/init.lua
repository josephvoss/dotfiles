return {
  -- essential
  'neovim/nvim-lspconfig',
  "tpope/vim-sensible", --- defaults
  "tpope/vim-vinegar", --- File browser
  --- preview window of keypresses to help remember commands
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
    dependencies = {
      "nvim-mini/mini.icons"
    },
  },
  --- completes
  {
    'saghen/blink.cmp',
    version = '1.*',
    -- build = 'nix run .#build-plugin',
    build = 'cargo build --release',
    opts = {
      sources = {
        default = { 'lsp', 'path', 'buffer' },
      },
    },
  },
  --- For syntax and syntastic linting toggles
  {
    "josephvoss/vim-unimpaired",
    config = function()
      vim.unimpaired_colorcolumn=80
    end
  },

  -- Git
  --- Git changes
  {
    "tpope/vim-fugitive",
    keys = {
      { '<leader>gg', '<cmd>G grep <cword><cr>', desc = 'Git grep word under cursor' },
      { '<leader>gb', '<cmd>GBrowse!<cr>', desc = 'Git browse to clipboard', mode = 'n' },
      { '<leader>gb', "<cmd>'<,'>GBrowse!<cr>", desc = 'Git browse to clipboard', mode = 'v' },
    },
    cmd = { "G", "Git", "Gwrite" },
  },
  {
    "mhinz/vim-signify",
    config = function()
      vim.g.signify_vcs_list = {"git"}
    end
  },
  --- Gbrowse integrations
  "tpope/vim-rhubarb",

  -- extra fts
  'google/vim-jsonnet',
  'jamessan/vim-gnupg',
  'kaarmu/typst.vim',
  -- tab scoped buffers
  {
    'tiagovla/scope.nvim',
    config = true,
  },
  -- jj
  {
    "nicolasgb/jj.nvim",
    version = "*",
    keys = {
      { '<leader>jd', '<cmd>J describe<cr>',       desc = 'jj: describe' },
      { '<leader>jl', '<cmd>J log<cr>',             desc = 'jj: log' },
      { '<leader>js', '<cmd>J status<cr>',          desc = 'jj: status' },
      { '<leader>jn', '<cmd>J new<cr>',             desc = 'jj: new' },
--      { '<leader>ja', '<cmd>J abandon<cr>',         desc = 'jj: abandon' },
--      { '<leader>ju', '<cmd>J undo<cr>',            desc = 'jj: undo' },
--      { '<leader>jr', '<cmd>J rebase<cr>',          desc = 'jj: rebase' },
--      { '<leader>jq', '<cmd>J squash<cr>',          desc = 'jj: squash' },
--      { '<leader>jb', '<cmd>J bookmark<cr>',        desc = 'jj: bookmark' },
      { '<leader>jgp', '<cmd>J git push<cr>',        desc = 'jj: git push' },
      { '<leader>jgf', '<cmd>J git fetch<cr>',       desc = 'jj: git fetch' },
    },
    config = function()
      require("jj").setup({})
    end,
  },
}
