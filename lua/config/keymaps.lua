-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--  Copy Path with leader + c + p
vim.api.nvim_set_keymap("n", "<leader>cp", ':let @+=expand("%:p")<CR>', { noremap = true, silent = true })
-- Add copy to pop up menu
vim.cmd([[amenu PopUp.Copy\ Path :let @+ = expand('%:p')<CR>]])
