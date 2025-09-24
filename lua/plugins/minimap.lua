-- lua/plugins/minimap.lua
return {
  "Isrothy/neominimap.nvim",
  init = function()
    vim.g.neominimap = {
      auto_enable = false, -- we'll enable safely below
      layout = "split", -- use split layout to avoid float race entirely
      exclude_filetypes = { "NvimTree", "neo-tree", "toggleterm", "lazy" },
      split = {
        minimap_width = 20,
      },
    }

    -- enable after a short-safe schedule since split is safer but still avoid startup churn
    --    vim.schedule(function()
    --      local ok, api = pcall(require, "neominimap.api")
    --      if ok and type(api.enable) == "function" then
    --        pcall(api.enable)
    --      end
    --    end)
  end,

  keys = {
    { "<leader>mm", "<cmd>Neominimap Toggle<cr>", desc = "Toggle minimap" },
    { "<leader>me", "<cmd>Neominimap Enable<cr>", desc = "Enable minimap" },
    { "<leader>md", "<cmd>Neominimap Disable<cr>", desc = "Disable minimap" },
    { "<leader>mb", "<cmd>Neominimap BufToggle<cr>", desc = "Toggle buffer minimap" },
  },

  config = function() end,
}
