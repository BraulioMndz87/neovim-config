return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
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
    config = function()
        local capabilities =
        require("cmp_nvim_lsp").default_capabilities()
        -- Apply capabilities to all language servers
        vim.lsp.config("*", {
            capabilities = capabilities,
        })        
        -- C and C++
        vim.lsp.enable("clangd")
        -- HTML
        vim.lsp.enable("html")
        vim.lsp.enable({ "pyright", "ts_ls" })
    end,
}
