# Neovim Config (LazyVim)

This is a personal Neovim configuration built on [LazyVim](https://lazyvim.github.io). It extends LazyVim defaults rather than replacing them.

## Architecture

- `init.lua` — bootstraps lazy.nvim, then delegates entirely to `lua/config/lazy.lua`
- `lua/config/` — core config loaded by LazyVim lifecycle hooks:
  - `lazy.lua` — plugin manager setup; imports `lazyvim.plugins`, the JSON extras, and `lua/plugins/`
  - `options.lua` — overrides LazyVim options (loaded before lazy.nvim startup)
  - `keymaps.lua` — custom keymaps (loaded on VeryLazy event)
  - `autocmds.lua` — custom autocommands (loaded on VeryLazy event)
- `lua/plugins/` — each file returns a lazy.nvim plugin spec table; files here override or extend LazyVim defaults
- `lazy-lock.json` — lockfile for plugin versions (commit this to pin versions)
- `lazyvim.json` — tracks which LazyVim extras are enabled
- `stylua.toml` — Lua formatter config (2-space indent, 120 col width)

## Plugin Conventions

Every file in `lua/plugins/` must return a table following the [lazy.nvim spec](https://lazy.folke.io/spec). To extend an existing LazyVim plugin's options without replacing them:

```lua
opts = function(_, opts)
  -- merge into opts here, e.g.:
  vim.list_extend(opts.ensure_installed, { "my_parser" })
end
```

Use plain `opts = { ... }` only when fully replacing defaults is intentional.

## Active Plugins (custom)

| Plugin | Purpose | Key binding |
|---|---|---|
| `poimandres.nvim` | Active colorscheme (last `vim.cmd("colorscheme …")` wins) | — |
| `kanagawa.nvim`, `onedark.nvim` | Alternate colorschemes (loaded but inactive) | — |
| `github/copilot.vim` | AI completions | `<C-J>` accept, `<C-]>`/`<C-[>` next/prev, `<C-e>` dismiss |
| `nvim-treesitter-context` | Breadcrumb / sticky context header | — |
| `codewindow.nvim` | Minimap | default keybinds applied |
| `jiaoshijie/undotree` | Undo history tree | `<leader>u` |
| `neoscroll.nvim` | Smooth scrolling | — |
| `gitsigns.nvim` | Git hunk decorations | — |

## LSP & Treesitter Focus

The LSP config (`lua/plugins/lsp.lua`) targets **Terraform** and **Python** workflows:
- `terraformls` + `tflint` installed via Mason
- Treesitter parsers: `terraform`, `hcl`, `python`, `lua`, `vim`, `vimdoc`, `query`, `c`

## Formatting

Format Lua files with [StyLua](https://github.com/JohnnyMorganz/StyLua):
```sh
stylua lua/
```
Config: 2-space indent, 120-column width (`stylua.toml`).

## Custom Keymaps

- `<leader>cp` — copy the current file's absolute path to clipboard
- Right-click context menu includes "Copy Path"
