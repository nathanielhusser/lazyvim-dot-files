-- Terraform Plugin

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "terraform", "hcl", "python", "lua", "vim", "vimdoc", "query", "c" })
      end
    end,
  },

  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      ---@type lspconfig.options
      servers = {
        terraformls = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = {
      "tflint",
      "terraform-ls",
    } },
  },
}
