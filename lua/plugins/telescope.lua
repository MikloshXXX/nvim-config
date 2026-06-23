return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "v0.2.2",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- optional but recommended
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")
      local actions = require("telescope.actions")

      telescope.setup({
        defaults = {
          initial_mode = "normal",
          preview = {
            treesitter = false,
          },
          mappings = {
            n = {
              ["q"] = actions.close,
              ["<Esc>"] = actions.close,

              ["j"] = actions.move_selection_next,
              ["k"] = actions.move_selection_previous,

              ["<CR>"] = actions.select_default,
              ["<C-v>"] = actions.select_vertical,
              ["<C-s>"] = actions.select_horizontal,
            },
          },
        },

        pickers = {
          buffers = {
            sort_mru = true,
            ignore_current_buffer = true,

            mappings = {
              n = {
                ["d"] = actions.delete_buffer,
              },
            },
          },
        },
      })

      vim.keymap.set("n", "<leader>bb", builtin.buffers, {
        desc = "Telescope buffers",
      })

      vim.keymap.set("n", "<leader>ff", builtin.find_files, {
        desc = "Telescope find files",
      })

      vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
        desc = "Telescope live grep",
      })

      vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
        desc = "Telescope help tags",
      })

      vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {
        desc = "Telescope recent files",
      })
    end,
  },
}
