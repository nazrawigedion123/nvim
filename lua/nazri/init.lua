-- Core editor config (options first so leader keys are set before plugins)
require("nazri.config.options")
require("nazri.config.keymaps")
require("nazri.config.autocmds")
-- config 
vim.opt.virtualedit="onemore"
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
  end
end
vim.opt.rtp:prepend(lazypath)

-- Auto-load every plugin spec under lua/nazri/plugins/
require("lazy").setup({
  spec = {
    { import = "nazri.plugins" },
  },
})
