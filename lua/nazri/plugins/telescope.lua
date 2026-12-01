return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Telescope find files" },
      { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Telescope live grep" },
      { "<leader>fs", function() require("telescope.builtin").live_grep() end, desc = "Telescope live grep" },
      { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Telescope buffers" },
      { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Telescope help tags" },
      { "<C-p>", function() require("telescope.builtin").git_files() end, desc = "Telescope git files" },
      { "<leader>dd", "<cmd>Telescope diagnostics<CR>", desc = "Diagnostics (Workspace)" },
      { "<leader>df", "<cmd>Telescope diagnostics buf=0<CR>", desc = "Diagnostics (Buffer)" },
    },
    opts = {},
  },
}
