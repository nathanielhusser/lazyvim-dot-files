return {
  {
    "github/copilot.vim",
    event = "InsertEnter",
    config = function()
      -- Disable default tab mapping so it doesn't conflict with completion plugins
      vim.g.copilot_no_tab_map = true

      -- Accept suggestion with Ctrl+J
      vim.keymap.set("i", "<C-J>", 'copilot#Accept("\\<CR>")', {
        expr = true,
        replace_keycodes = false,
        desc = "Copilot: Accept suggestion",
      })

      -- Navigate between suggestions
      vim.keymap.set("i", "<C-]>", "<Plug>(copilot-next)", { desc = "Copilot: Next suggestion" })
      vim.keymap.set("i", "<C-[>", "<Plug>(copilot-previous)", { desc = "Copilot: Previous suggestion" })

      -- Dismiss suggestion
      vim.keymap.set("i", "<C-e>", "<Plug>(copilot-dismiss)", { desc = "Copilot: Dismiss suggestion" })
    end,
  },
}
