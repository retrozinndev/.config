return {
    cmd = { "node_modules/.bin/astro-ls", "--stdio" },
    root_markers = { "package.json", "tsconfig.json", "astro.config.mjs" },
    filetypes = { "astro" },
    init_options = {
        typescript = {
            tsdk = "node_modules/typescript/lib"
        }
    },
};
