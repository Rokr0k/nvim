return {
    {
        "williamboman/mason-lspconfig.nvim",
        init = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.keymap.set("n", "<leader>gq", function()
                vim.lsp.buf.format({ async = true })
            end, {})
        end,
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "hrsh7th/cmp-nvim-lsp",
        },
    },
}
