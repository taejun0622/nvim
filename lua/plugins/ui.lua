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

  -- Disable neo-tree (use snacks explorer instead)
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },

  -- Disable LazyVim default terminal to avoid conflicts
  {
    "folke/snacks.nvim",
    keys = {
      { "<c-/>", false },
      { "<c-_>", false },
    },
  },

  -- Terminal (toggleterm)
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    lazy = false,
    config = function()
      require("toggleterm").setup({
        size = function(term)
          if term.direction == "vertical" then
            return vim.o.columns * 0.4
          end
          return 15
        end,
        open_mapping = false,
        direction = "vertical",
        shade_terminals = false,
        persist_size = true,
        close_on_exit = true,
        shell = vim.o.shell,
      })
      vim.keymap.set("n", [[<C-\>]], "<cmd>ToggleTerm direction=vertical<cr>", { desc = "Toggle Terminal" })
      vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm direction=vertical<cr>", { desc = "Toggle Terminal" })
      vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "Float Terminal" })
    end,
  },
}
