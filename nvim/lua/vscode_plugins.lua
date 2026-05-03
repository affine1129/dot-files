-- Plugins loaded when running inside VSCode (via VSCode Neovim extension)
-- Edit this file to control what is available in VSCode.
-- Plugins NOT listed here are only loaded in standalone Neovim.

return {
  -- Text manipulation
  {
    'kylechui/nvim-surround',
    config = function()
      require("nvim-surround").setup({})
    end
  },
  -- Commenting
  {
    'preservim/nerdcommenter',
    init = function()
      vim.g.NERDCreateDefaultMappings = 0
    end,
    config = function()
      vim.g.NERDSpaceDelims = 1
      vim.g.NERDTrimTrailingWhitespace = 1
      vim.g.NERDDefaultAlign = 'left'
    end
  },

  -- Visual * search
  { 'thinca/vim-visualstar' },

  -- Increment / decrement extended values (dates, booleans, etc.)
  {
    'monaqa/dial.nvim',
    config = function()
      vim.keymap.set("n", "<C-a>", function()
        require("dial.map").manipulate("increment", "normal")
      end)
      vim.keymap.set("n", "<C-x>", function()
        require("dial.map").manipulate("decrement", "normal")
      end)
      vim.keymap.set("v", "<C-a>", function()
        require("dial.map").manipulate("increment", "visual")
      end)
      vim.keymap.set("v", "<C-x>", function()
        require("dial.map").manipulate("decrement", "visual")
      end)
      local augend = require("dial.augend")
      require("dial.config").augends:register_group {
        default = {
          augend.integer.alias.decimal_int,
          augend.date.alias["%Y/%m/%d"],
          augend.date.alias["%Y-%m-%d"],
          augend.date.alias["%H:%M"],
          augend.constant.alias.alpha,
          augend.constant.alias.Alpha,
          augend.constant.new { elements = { "and", "or" },   word = true,  cyclic = true },
          augend.constant.new { elements = { "&&", "||" },    word = false, cyclic = true },
          augend.constant.new { elements = { "true", "false" }, word = true, cyclic = true },
          augend.constant.new { elements = { "True", "False" }, word = true, cyclic = true },
        },
      }
    end
  },

  -- Treesitter (text objects work in VSCode; highlighting is handled by VSCode)
  {
    'nvim-treesitter/nvim-treesitter',
    opts = {
      ensure_installed = { "python", "typescript", "html", "markdown" },
      auto_install = true,
      sync_install = false,
      highlight = {
        enable = false, -- VSCode handles syntax highlighting
      },
    }
  },

  -- Smooth scrolling
  {
    'karb94/neoscroll.nvim',
    config = function()
      require('neoscroll').setup()
    end
  },

  -- Open URLs in browser
  {
    'tyru/open-browser.vim',
    config = function()
      vim.g.netrw_nogx = 1
    end
  },
}
