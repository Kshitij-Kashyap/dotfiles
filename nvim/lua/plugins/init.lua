return {
  {
    "stevearc/conform.nvim",
    lazy = false,
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- LuaLS completion for your Neovim config (requires lua_ls from Mason below).
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },

  -- Installs the LSP servers and formatters referenced in configs/lspconfig.lua and configs/conform.lua.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    cmd = {
      "MasonToolsInstall",
      "MasonToolsInstallSync",
      "MasonToolsUpdate",
      "MasonToolsUpdateSync",
      "MasonToolsClean",
    },
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "html-lsp",
        "css-lsp",
        "typescript-language-server",
        "pyright",
        "json-lsp",
        "eslint-lsp",
        "lua-language-server",
        "stylua",
        "prettier",
      },
      auto_update = false,
      run_on_start = true,
      start_delay = 3000,
      debounce_hours = 5,
    },
  },

  -- nvim-treesitter main is the v0.12 rewrite. NvChad's TSInstallAll reads opts.ensure_installed
  -- as a table, so keep it a table and load base46's syntax caches ourselves in init().
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      pcall(function()
        dofile(vim.g.base46_cache .. "syntax")
        dofile(vim.g.base46_cache .. "treesitter")
      end)
    end,
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "markdown",
        "markdown_inline",
        "javascript",
        "typescript",
        "python",
        "regex",
      },
    },
  },

  -- Textobjects use the new standalone module API instead of the removed configs.setup().
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    config = function()
      require("nvim-treesitter-textobjects").setup {
        select = { lookahead = true },
        move = { set_jumps = true },
      }

      local select = require "nvim-treesitter-textobjects.select"
      for _, mode in ipairs { "x", "o" } do
        vim.keymap.set(mode, "af", function()
          select.select_textobject("@function.outer", "textobjects")
        end, { desc = "Select around function" })
        vim.keymap.set(mode, "if", function()
          select.select_textobject("@function.inner", "textobjects")
        end, { desc = "Select inside function" })
        vim.keymap.set(mode, "ac", function()
          select.select_textobject("@class.outer", "textobjects")
        end, { desc = "Select around class" })
        vim.keymap.set(mode, "ic", function()
          select.select_textobject("@class.inner", "textobjects")
        end, { desc = "Select inside class" })
      end

      local move = require "nvim-treesitter-textobjects.move"
      for _, mode in ipairs { "n", "x", "o" } do
        vim.keymap.set(mode, "]f", function()
          move.goto_next_start("@function.outer", "textobjects")
        end, { desc = "Next function" })
        vim.keymap.set(mode, "[f", function()
          move.goto_previous_start("@function.outer", "textobjects")
        end, { desc = "Previous function" })
        vim.keymap.set(mode, "]c", function()
          move.goto_next_start("@class.outer", "textobjects")
        end, { desc = "Next class" })
        vim.keymap.set(mode, "[c", function()
          move.goto_previous_start("@class.outer", "textobjects")
        end, { desc = "Previous class" })
      end
    end,
  },

  {
    "NvChad/nvim-colorizer.lua",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("colorizer").setup {
        user_default_options = {
          names = false,
        },
      }
    end,
  },

  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  {
    "folke/todo-comments.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- Shared renderer for OpenCode buffers (also handles normal markdown files).
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "opencode_output" },
    opts = {
      file_types = { "markdown", "opencode_output" },
      anti_conceal = { enabled = false },
    },
  },

  -- Snacks replaces indent-blankline so guides are not drawn twice.
  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = false,
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      notifier = { enabled = true },
      indent = { enabled = true },
      picker = { enabled = true },
    },
    config = function(_, opts)
      require("snacks").setup(opts)
      vim.ui.select = require("snacks").picker.select
    end,
  },

  -- Restore the old floating command-line popup (was in the original dotfiles).
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      cmdline = { view = "cmdline_popup" },
      views = {
        cmdline_popup = {
          position = { row = 5, col = "50%" },
          size = { width = 60, height = "auto" },
          border = { style = "rounded" },
        },
      },
    },
  },

  -- Extra tools: HTML/JSX tag pairing, surroundings, outline, git diffs, focus mode, marks, docstrings.
  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
    opts = {},
  },

  {
    "echasnovski/mini.surround",
    event = "VeryLazy",
    opts = {},
  },

  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen", "AerialClose", "AerialInfo" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      backends = { "lsp", "treesitter" },
      layout = { default_direction = "prefer_right" },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    opts = { window = { width = 1, height = 1 } },
  },

  {
    "folke/twilight.nvim",
    cmd = "Twilight",
    opts = {},
  },

  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("harpoon").setup()
    end,
  },

  {
    "danymat/neogen",
    cmd = "Neogen",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },

  -- Lazy-loaded only when you run :Opencode (requires the opencode CLI + a connected provider).
  {
    "sudo-tee/opencode.nvim",
    cmd = "Opencode",
    opts = {},
  },
}
