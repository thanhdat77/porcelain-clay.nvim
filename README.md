# porcelain-clay.nvim

Warm porcelain surfaces, terracotta anchors, and smoky ceramic glazes for **Neovim** (`0.9+`).
Official Neovim port of the [**Porcelain & Clay**](https://github.com/thanhdat77/porcelain-clay) color scheme.

## Features

- **WCAG AA / AAA daytime readability**: Unglazed porcelain canvas (`#FAFAF7`), charcoal text (`#2E2A26`, `13.6:1`), terracotta primary anchor (`#9E5A3C`, `5.04:1`), smoky ceramic-blue types (`#546E7A`, `5.16:1`), and light-safe terminal ANSI colors.
- **Handcrafted semantic syntax**: Follows the [Porcelain & Clay Style Guide](https://github.com/thanhdat77/porcelain-clay/blob/main/docs/style-guide.md) across Treesitter, LSP Semantic Tokens, Diagnostics, and Markdown prose.
- **Built-in plugin integrations**:
  - `lualine.nvim` (`options = { theme = "auto" }` or `"porcelain-clay"`)
  - `bufferline.nvim`
  - `snacks.nvim` (Picker, Dashboard, Notifier, Indent)
  - `telescope.nvim`
  - `neo-tree.nvim`
  - `gitsigns.nvim` & ceramic-wash `vimdiff`
  - `blink.cmp` & `nvim-cmp`
  - `mini.nvim` (starter, statusline, files, indentscope)
  - `which-key.nvim`, `flash.nvim`, `lazy.nvim`

## Installation (`lazy.nvim`)

```lua
{
  "thanhdat77/porcelain-clay.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false,
    terminal_colors = true,
    dim_inactive = false,
    styles = {
      comments = { italic = true },
      keywords = { bold = false },
      functions = { bold = false },
      types = { italic = false },
    },
  },
  config = function(_, opts)
    require("porcelain_clay").setup(opts)
    vim.cmd.colorscheme("porcelain-clay")
  end,
}
```

With **LazyVim**:

```lua
{
  { "thanhdat77/porcelain-clay.nvim", priority = 1000 },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "porcelain-clay",
    },
  },
}
```

## Customization

```lua
require("porcelain_clay").setup({
  transparent = true,
  on_colors = function(colors)
    -- override palette tokens before highlights are built
  end,
  on_highlights = function(hl, colors)
    hl.CursorLineNr = { fg = colors.mark, bold = true }
  end,
})
```

## Ecosystem

- **Specification, Style Guide & Terminal/Herdr Ports**: [`thanhdat77/porcelain-clay`](https://github.com/thanhdat77/porcelain-clay)
- **Omarchy Desktop Theme**: [`thanhdat77/omarchy-porcelain-clay-theme`](https://github.com/thanhdat77/omarchy-porcelain-clay-theme)

## License

[MIT](LICENSE) © 2026 thanhdat77.
