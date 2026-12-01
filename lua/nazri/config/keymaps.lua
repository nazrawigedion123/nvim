local map = vim.keymap.set

-- File explorer
map("n", "<leader>pv", vim.cmd.Ex, { desc = "Open file explorer" })

-- Move selected lines in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor centered when jumping through search results
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- System clipboard yank
map("n", "<leader>y", '"+Y', { desc = "Yank line to system clipboard" })
map("v", "<leader>y", '"+y', { desc = "Yank selection to system clipboard" })
