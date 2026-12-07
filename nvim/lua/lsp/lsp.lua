require("lsp/plugins");

-- enable all configs in lsp/*
local config_dir = vim.fn.stdpath("config");
local config_names = vim.split(vim.fn.glob(config_dir .. "/*"), '\n', { trimempty=true });

for _, name in ipairs(config_names) do
    vim.lsp.enable(name);
end
