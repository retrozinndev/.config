vim.pack.add({
    { src = "https://github.com/folke/trouble.nvim" },
    { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" }
});

-- cmp
require("lsp/completion");
require("lsp/cmp");

-- rustaceanvim
require("lsp/rustacean");

-- trouble.nvim
require("trouble").setup();

-- tiny-inline-diagnostic
vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = false
});
local tid = require("tiny-inline-diagnostic");
tid.setup();
tid.enable();

vim.api.nvim_create_autocmd("LspAttach", {
    pattern = "*",
    callback = function (ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id);
        if client == nil or client.server_capabilities.semanticTokensProvider ~= nil then
            return;
        end

        pcall(vim.treesitter.start, ev.buf);
    end
});
