return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            -- Scripting
            bashls = true,

            -- Systems Programming
            clangd = true,
            gopls = true,
            nim_langserver = true,

            -- Web Development
            html = true,
            cssls = true,
            vtsls = true,
            tailwindcss = true
        }
    },
    config = function(_, opts)
        local servers = opts.servers
        local capabilities = require("blink.cmp").get_lsp_capabilities()
        for name, config in pairs(servers) do
            if config == true then
                config = {}
            end

            if next(config) ~= nil then
                local lsp_config = vim.tbl_deep_extend("force", { capabilities = capabilities }, config)
                lsp_config.manual_install = nil
                vim.lsp.config(name, lsp_config)
            end

            vim.lsp.enable(name)
        end

        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local client = assert(vim.lsp.get_client_by_id(args.data.client_id), "must have valid client")

                local settings = servers[client.name]
                if type(settings) ~= "table" then
                    settings = {}
                end

                vim.opt_local.omnifunc = "v:lua.vim.lsp.omnifunc"
            end,

            vim.lsp.inlay_hint.enable(true),
            vim.diagnostic.config({ virtual_text = true, virutal_lines = true }),
        })
    end,
}
