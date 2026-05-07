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
  {
    "shumphrey/fugitive-gitlab.vim",
    config = function()
      vim.g.fugitive_gitlab_domains = {'https://gitlab.cfdata.org'}
    end
  },

  -- extra fts
  'google/vim-jsonnet',
  'jamessan/vim-gnupg',
  'kaarmu/typst.vim',
  'saltstack/salt-vim',
  -- tab scoped buffers
  {
    'tiagovla/scope.nvim',
    config = true,
  },
  -- gitlab MRs
  {
    "harrisoncramer/gitlab.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "nvim-tree/nvim-web-devicons", -- Recommended but not required. Icons in discussion tree.
    },
    build = function () require("gitlab.server").build(true) end, -- Builds the Go binary
    keys = {
      { '<leader>gm', function() require("gitlab").choose_merge_request() end, desc = 'GitLab: Choose MR' },
      { '<leader>gr', function() require("gitlab").review() end, desc = 'GitLab: Review current MR' },
      { '<leader>gs', function() require("gitlab").summary() end, desc = 'GitLab: MR Summary' },
      { '<leader>gA', function() require("gitlab").approve() end, desc = 'GitLab: Approve MR' },
      { '<leader>gR', function() require("gitlab").revoke() end, desc = 'GitLab: Revoke approval' },
      { '<leader>gc', function() require("gitlab").create_comment() end, desc = 'GitLab: Create comment' },
      { '<leader>gC', function() require("gitlab").create_multiline_comment() end, desc = 'GitLab: Create multiline comment', mode = 'v' },
      { '<leader>gn', function() require("gitlab").create_note() end, desc = 'GitLab: Create note' },
    },
    config = function()
      require("gitlab").setup({
        auth_provider = function()
          -- Run pass command to get GitLab token
          local handle = io.popen("pass show gitlab-api-rw")
          if handle then
            local token = handle:read("*l") -- Read first line only
            handle:close()
            return token, "https://gitlab.cfdata.org", nil
          end
          return nil, nil, "Failed to retrieve token from pass"
        end,
      })
    end,
  },
  -- pi
  {
    dir = "/Users/jvoss/dev-external/aliou/nvim-pi/",
    config = function()
      require("pi-nvim").setup({
        auto_start = true,
        data_dir = nil,

        -- Pi CLI flags
        models = nil,
        provider = nil,
        model = nil,
        thinking = nil,
        extra_args = nil,

        -- Window configuration
        win = {
          layout = "auto",
          width_threshold = 150,
          width = 80,
          height = 20,
          focus_source_on_stopinsert = true, -- switch to source window on exiting terminal mode
          keys = {
            close = { "<C-q>", mode = "n", desc = "Close Pi" },
            stopinsert = { "<C-q>", mode = "t", desc = "Exit terminal mode" },
            suspend = { "<C-z>", mode = "t", desc = "Suspend Neovim" },
            picker = { "<C-Space>", mode = "t", desc = "Open context picker" },
          },
        },
      })
      vim.keymap.set("n", "<leader>po", require("pi-nvim").open, { desc = "Open Pi" })
      vim.keymap.set("n", "<leader>pc", require("pi-nvim").close, { desc = "Close Pi" })
      vim.keymap.set("n", "<leader>pp", require("pi-nvim").toggle, { desc = "Toggle Pi" })
    end,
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
