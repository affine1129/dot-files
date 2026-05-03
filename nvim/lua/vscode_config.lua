-- VSCode Neovim specific settings
-- This file is loaded only when running inside VSCode (vim.g.vscode is set)

local vscode = require('vscode')
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Keep system clipboard integration explicit in VSCode mode.
vim.opt.clipboard = 'unnamedplus'

-- Basic parity with local keymaps
map('n', ';', ':', opts)
map('n', '<Space><Space>', function() vscode.action('editor.toggleFold') end, opts)
map('v', '<C-c>', '<Esc>', opts)

-- LSP keymaps mapped to VSCode commands
map('n', 'K',  function() vscode.action('editor.action.showHover') end, opts)
map('n', 'gf', function() vscode.action('editor.action.formatDocument') end, opts)
map('n', 'gr', function() vscode.action('editor.action.goToReferences') end, opts)
map('n', 'gd', function() vscode.action('editor.action.revealDefinition') end, opts)
map('n', 'gD', function() vscode.action('editor.action.revealDeclaration') end, opts)
map('n', 'gi', function() vscode.action('editor.action.goToImplementation') end, opts)
map('n', 'gt', function() vscode.action('editor.action.goToTypeDefinition') end, opts)
map('n', 'gn', function() vscode.action('editor.action.rename') end, opts)
map('n', 'ga', function() vscode.action('editor.action.quickFix') end, opts)
map('n', 'ge', function() vscode.action('editor.action.showHover') end, opts)
map('n', 'g]', function() vscode.action('editor.action.marker.next') end, opts)
map('n', 'g[', function() vscode.action('editor.action.marker.prev') end, opts)

-- Pane splitting
map('n', 'ss', function() vscode.action('workbench.action.splitEditorDown') end, opts)
map('n', 'sv', function() vscode.action('workbench.action.splitEditor') end, opts)

-- Window/pane navigation mapped to VSCode pane commands
map('n', '<C-h>', function() vscode.action('workbench.action.focusLeftGroup') end, opts)
map('n', '<C-j>', function() vscode.action('workbench.action.focusBelowGroup') end, opts)
map('n', '<C-k>', function() vscode.action('workbench.action.focusAboveGroup') end, opts)
map('n', '<C-l>', function() vscode.action('workbench.action.focusRightGroup') end, opts)

-- Tab navigation
map('n', 'H', "<Cmd>call VSCodeNotify('workbench.action.previousEditor')<CR>", opts)
map('n', 'L', "<Cmd>call VSCodeNotify('workbench.action.nextEditor')<CR>", opts)
map('n', '<C-[>', function() vscode.action('workbench.action.previousEditor') end, opts)
map('n', '<C-]>', function() vscode.action('workbench.action.nextEditor') end, opts)
map('n', '<C-w><C-w>', function() vscode.action('workbench.action.closeActiveEditor') end, opts)

-- File/search commands (replaces Telescope)
map('n', '<leader>ff', function() vscode.action('workbench.action.quickOpen') end, opts)
map('n', '<leader>fg', function() vscode.action('workbench.action.findInFiles') end, opts)

-- File explorer (replaces nvim-tree / oil)
map('n', '<C-n>',   function() vscode.action('workbench.action.toggleSidebarVisibility') end, opts)
map('n', '<C-S-n>', function() vscode.action('workbench.action.toggleSidebarVisibility') end, opts)

-- Save (omit :SessionSave which is not available in VSCode)
map('n', '<leader>w', function() vscode.action('workbench.action.files.save') end, opts)
map('n', '<leader>q', function() vscode.action('workbench.action.closeActiveEditor') end, opts)

-- Git commands (replaces diffview / git-messenger / vim-gitgutter)
map('n', 'gm', function() vscode.action('editor.action.showHover') end, opts)
map('n', 'g[', function() vscode.action('editor.action.marker.prev') end, opts)
map('n', 'g]', function() vscode.action('editor.action.marker.next') end, opts)
map('n', 'do', function() vscode.action('workbench.view.scm') end, opts)
