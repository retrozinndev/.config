require("util");

local capabilities = vim.lsp.protocol.make_client_capabilities();
local cmp_capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities);

for _, cfg in ipairs(vim.lsp.get_configs()) do
    vim.lsp.config(cfg.name, {
        capabilities = cmp_capabilities
    });
    vim.lsp.enable(cfg.name);
end
