-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode" })
-- vim.keymap.set({ "i", "c", "t" }, "jk", "<Esc>", { desc = "jk exit" })
vim.keymap.set({ "i", "c", "t", "v" }, "<C-c>", "<Esc>")
vim.keymap.set({ "n" }, "<C-c>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "k", "<cmd>q<cr>", { desc = "Quit" })
vim.keymap.set("n", "h", "<cmd>w<cr>", { desc = "Save" })
vim.keymap.set("n", "jj", "<cmd>wq<cr>", { desc = "Save and Quit" })
vim.keymap.set("n", "l", "gcc", { remap = true, desc = "Toggle Comment Line" })
vim.keymap.set("x", "l", "gc",  { remap = true, desc = "Toggle Comment Selection" })
