return {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    settings = {
        Lua = {
            telemetry = {
                enable = false;
            },
            workspace = {
                library = Concat_arrays(
                    Concat_arrays(
                        vim.api.nvim_get_runtime_file("", true),
                        vim.api.nvim_get_runtime_file("lua/lspconfig", false)
                    ),
                    {
                        "/usr/share/hypr/stubs"
                    }
                )
            }
        }
    }
};
