vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "-", function()
  local dir = vim.fn.expand("%:p:h")

  if dir == "" then
    dir = vim.fn.getcwd()
  end

  vim.cmd("Explore " .. vim.fn.fnameescape(dir))
end, {
  desc = "Open netrw in current file directory",
})

vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", ":bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bb", ":b#<CR>", { desc = "Previous used buffer" })
vim.keymap.set("n", "<leader>bd", ":bd<CR>", { desc = "Delete buffer" })
vim.keymap.set("n", "<leader>bD", ":bd!<CR>", { desc = "Force delete buffer" })

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({ 
    spec = {
        { import = "plugins" },
    },
})

-- Extra transparency override.
-- Some highlight groups may still get background from colorscheme/plugin defaults.
local function make_transparent()
    local groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "SignColumn",
        "EndOfBuffer",
        "LineNr",
    }

    for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
end

make_transparent()

vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
    callback = make_transparent,
})

vim.cmd("colorscheme oxocarbon")
