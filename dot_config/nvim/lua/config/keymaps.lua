vim.keymap.set("n", "<leader>e", vim.cmd.Ex, { desc = "Open File Explorer" })

vim.keymap.set("n", "<leader>t", ":<C-u>tabnew<Space>", { desc = "Edit a File in a Tab" })
vim.keymap.set("n", "<leader><Tab>", "g<Tab>", { desc = "Go to Last Active Tab" })
vim.keymap.set("n", "<Bar>", ":<C-u>vnew<Space>", { desc = "Edit a File in a Vertical Split" })

vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll Up" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll Down" })

-- For older terminals emulators
-- vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Comment Line" })
-- vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Comment Selected Lines" })

vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Comment Line" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Comment Selected Lines" })

vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { desc = "Rename Symbol" })
vim.keymap.set("n", "<leader>.", vim.lsp.buf.code_action, { desc = "Show Code Actions" })

local telescope = require("telescope.builtin")

vim.keymap.set("n", "<C-p>", telescope.find_files, { desc = "Find Files" })
vim.keymap.set("n", "<C-f>", telescope.live_grep, { desc = "Find in Files" })

vim.keymap.set("n", "<F12>", telescope.lsp_definitions, { desc = "Go to Definition" })
vim.keymap.set("n", "<F24>", telescope.lsp_references, { desc = "Show Implementations" })
vim.keymap.set("n", "<C-o>", telescope.lsp_document_symbols, { desc = "Show Symbols Outline" })
vim.keymap.set("n", "<C-m>", function()
    telescope.diagnostics({ root_dir = true })
end, { desc = "Display Diagnostics" })
