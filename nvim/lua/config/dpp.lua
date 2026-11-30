local dpp_base = vim.fn.stdpath("cache") .. "/dpp"

local dpp_src = dpp_base .. "/repos/github.com/Shougo/dpp.vim"
local denops_src = dpp_base .. "/repos/github.com/vim-denops/denops.vim"
local ext_installer = dpp_base .. "/repos/github.com/Shougo/dpp-ext-installer"
local protocol_git = dpp_base .. "/repos/github.com/Shougo/dpp-protocol-git"
local ext_toml = dpp_base .. "/repos/github.com/Shougo/dpp-ext-toml"
local ext_lazy = dpp_base .. "/repos/github.com/Shougo/dpp-ext-lazy"

local dpp_config = vim.fn.stdpath("config") .. "/denops/dpp/config.ts"

vim.opt.runtimepath:prepend(denops_src)
vim.g["denops#deno"] = vim.fn.exepath("deno")

-- dpp.vim
vim.opt.runtimepath:prepend(dpp_src)

-- Extensions
vim.opt.runtimepath:append(ext_toml)
vim.opt.runtimepath:append(ext_installer)
vim.opt.runtimepath:append(protocol_git)
vim.opt.runtimepath:append(ext_lazy)

local dpp = require("dpp")

local load_failed = dpp.load_state(dpp_base)
vim.notify("dpp.load_state() = " .. tostring(load_failed))

if load_failed then
  vim.api.nvim_create_autocmd("User", {
    pattern = "DenopsReady",
    callback = function()
      dpp.make_state(dpp_base, dpp_config)
    end,
  })
end

vim.api.nvim_create_autocmd("User", {
  pattern = "Dpp:makeStatePost",
  callback = function()
    vim.notify("dpp make_state() is done")
  end,
})
