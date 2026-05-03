require("config.lazy")
require("base")
require("options")
if vim.g.vscode then
  require("vscode_config")
else
  require("keymaps")
  require("autocmds")
  require("colorscheme")
end
