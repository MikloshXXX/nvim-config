return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = function()
            require("nvim-treesitter").install({
                "c",
                "cpp",
                "lua",
                "bash",
                "make",
                "python",
                "vim",
                "vimdoc",
                "markdown",
                "markdown_inline",
            })
        end,
        config = function()
            require("nvim-treesitter").setup()

            vim.api.nvim_create_autocmd("FileType", {
                pattern = {
                    "c",
                    "cpp",
                    "lua",
                    "sh",
                    "bash",
                    "make",
                    "python",
                    "vim",
                    "help",
                    "markdown",
                },
                callback = function()
                    pcall(vim.treesitter.start)
                end,
            })
        end,
    },
}
