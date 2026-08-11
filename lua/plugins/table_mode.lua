return {
  {
    'dhruvasagar/vim-table-mode',
    ft = { 'markdown', 'text' }, -- lazy-load on filetypes you use tables in; remove to load always
    cmd = { 'TableModeToggle', 'Tableize' },
    init = function()
      -- optional: change the leader used for table-mode mappings (default is <leader>t)
      -- vim.g.table_mode_map_prefix = '<leader>t'
    end,
  },
}
