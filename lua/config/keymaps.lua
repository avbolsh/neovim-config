-- ~/.config/nvim/lua/config/keymaps.lua
local keymap = vim.keymap.set

-- Основные keymaps
keymap("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })

-- LSP keymaps (будут работать когда LSP подключится)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local opts = { buffer = bufnr }

    keymap("n", "K", vim.lsp.buf.hover, opts)
    keymap("n", "gd", vim.lsp.buf.definition, opts)
    keymap("n", "gr", vim.lsp.buf.references, opts)
    keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    keymap("n", "gl", vim.diagnostic.open_float, opts)
  end,
})
