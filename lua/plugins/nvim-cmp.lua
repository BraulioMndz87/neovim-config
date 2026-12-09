
return {
    {
        "hrsh7th/nvim-cmp",
        event = { "InsertEnter", "CmdlineEnter" },

        dependencies = {
            -- LSP
            "hrsh7th/cmp-nvim-lsp",

            -- Completion sources
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",

            -- Snippets
            {
                "L3MON4D3/LuaSnip",
                dependencies = {
                    "saadparwaiz1/cmp_luasnip",
                },
            },

            -- Tailwind colorizer
            {
                "roobert/tailwindcss-colorizer-cmp.nvim",
                opts = {
                    completion = {
                        autocomplete = {
                            require("cmp.types").cmp.TriggerEvent.TextChanged,
                        },
                    },
                    color_square_width = 2,
                },
            },
        },

        opts = function()
            local cmp = require("cmp")

            return {
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },

                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({
                        select = true,
                    }),

                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),

                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),

                formatting = {
                    format = function(entry, item)
                        return require(
                            "tailwindcss-colorizer-cmp"
                        ).formatter(entry, item)
                    end,
                },

                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "path" },
                }, {
                    { name = "buffer" },
                }),
            }
        end,

        config = function(_, opts)
            local cmp = require("cmp")

            cmp.setup(opts)

            -- Command-line completion
            cmp.setup.cmdline(":", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = "path" },
                    { name = "cmdline" },
                }),
                matching = {
                    disallow_symbol_nonprefix_matching = false,
                },
            })

            -- Search completion
            cmp.setup.cmdline({ "/", "?" }, {
                mapping = cmp.mapping.preset.cmdline(),
                sources = {
                    {
                        name = "path",
                        option = {
                            trailing_slash = true,
                            label_trailing_slash = true,
                            get_cwd = function()
                                return vim.fn.getcwd()
                            end,
                        },
                        priority = 100,
                    },
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                },
            })
        end,
    },
}

