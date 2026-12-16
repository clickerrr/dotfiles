vim.g.mapleader = " "

local keymap = vim.keymap

keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
keymap.set("n", "<leader>pv", vim.cmd.Ex)

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear highlighted search" })

keymap.set("n", "<leader>=", "<C-a>", { desc = "Increment Number" })
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement Number" })

keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>sd", "<C-w>K", { desc = "Move window to top vertical" })
keymap.set("n", "<leader>sl", "<C-w>H", { desc = "Move window to left horizontal" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>s>", "5<C-w><", { desc = "Resize split right" })
keymap.set("n", "<leader>s<", "5<C-w>>", { desc = "Resize split left" })
keymap.set("n", "<leader>s+", "5<C-w>+", { desc = "Resize split up" })
keymap.set("n", "<leader>s-", "5<C-w>-", { desc = "Resize split down" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-- Remap delete and change operations to use the black hole register
keymap.set({ "n", "v" }, "d", '"_d')
keymap.set({ "n", "v" }, "c", '"_c')
