return {
  -- Cyberpunk theme (cyberdream)
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      italic_comments = true,
      borderless_pickers = false,
    },
  },

  -- Set cyberdream as colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cyberdream",
    },
  },

  -- Neo-tree on the right side
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      window = {
        position = "right",
        width = 35,
      },
    },
  },

  -- Terminal on the right side
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<C-`>", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Toggle Terminal" },
      { "<leader>tt", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Toggle Terminal" },
      { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Float Terminal" },
    },
    opts = {
      size = function(term)
        if term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
        return 15
      end,
      open_mapping = [[<C-`>]],
      direction = "vertical",
      shade_terminals = false,
      persist_size = true,
      close_on_exit = true,
      shell = vim.o.shell,
    },
  },
}
