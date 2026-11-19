return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
        },
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },

        opts = {
            ensure_installed = {
                "clangd",
                "pyright",
                "ts_ls",
                "eslint",
                "html",
                "cssls",
                "tailwindcss",
                "lua_ls",
                "rust_analyzer",
                "jdtls",
                "intelephense",
                "jsonls",
                "yamlls",
                "bashls",
                "dockerls",
                "terraformls",
                "marksman",
                "sqlls",
            },

            automatic_enable = true,
        },
    },
}
