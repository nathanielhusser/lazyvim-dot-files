return {
  {
    "nvim-mini/mini.map",
    event = "VeryLazy",
    config = function()
      local map = require("mini.map")
      map.setup({
        integrations = {
          map.gen_integration.builtin_search(),
          map.gen_integration.diagnostic(),
          map.gen_integration.gitsigns(),
        },
      })
      vim.keymap.set("n", "<leader>mm", map.toggle, { desc = "Toggle minimap" })
      vim.keymap.set("n", "<leader>mo", map.open, { desc = "Open minimap" })
      vim.keymap.set("n", "<leader>mc", map.close, { desc = "Close minimap" })
      vim.keymap.set("n", "<leader>mf", map.toggle_focus, { desc = "Focus minimap" })
    end,
  },
}
