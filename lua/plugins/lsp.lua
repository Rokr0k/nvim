return {
    {
        "williamboman/mason-lspconfig.nvim",
        init = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local client = vim.lsp.get_client_by_id(args.data.client_id)
                    if client:supports_method("textDocument/formatting") then
                        vim.keymap.set("n", "<leader>gq", function()
                            vim.lsp.buf.format({ async = true })
                        end, { buffer = args.buf })
                    end
                end,
            })
        end,
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "hrsh7th/cmp-nvim-lsp",
        },
    },
}
