local M = {}

function M.get()
  return {
    none = "NONE",

    -- Surfaces
    base = "#FAFAF7",      -- Porcelain primary canvas
    surface = "#F2EFE9",   -- Cream porcelain (Surface 1: bars, sidebars, cursorline)
    overlay = "#E5DFD5",   -- Light clay (Surface 2: floats, popups, pmenu)
    selection = "#E8DFD3", -- Warm selection (10.8:1 with text)
    border = "#D6CEC2",    -- Soft structural divider

    -- Typography
    text = "#2E2A26",      -- Charcoal clay (13.6:1)
    subtext = "#575049",   -- Kiln ash (7.61:1 — operators, properties, secondary UI)
    muted = "#7A7066",     -- Warm stone (4.63:1 — comments, line numbers)
    subtle = "#B59B80",    -- Beige clay (decorative borders & guides)

    -- Brand accents
    accent = "#9E5A3C",    -- Terracotta (5.04:1 — UI focus and cursor, not numeric literals)
    mark = "#546E7A",      -- Smoky ceramic glaze (5.16:1 — types, secondary badges)

    -- Glaze hues (Normal ANSI 1-6)
    red = "#B84A39",
    green = "#4E7A5B",
    yellow = "#946728",
    blue = "#3B668C",
    magenta = "#8C5675",
    cyan = "#367373",

    -- Deepened kiln hues (Light-safe Bright ANSI 9-14)
    bright_red = "#A13828",
    bright_green = "#3B6B49",
    bright_yellow = "#805519",
    bright_blue = "#2A547A",
    bright_magenta = "#7A3F61",
    bright_cyan = "#266161",

    -- Syntax colors are brighter than their terminal ANSI counterparts.
    syntax_keyword = "#256B9D",
    syntax_function = "#946956",
    syntax_method = "#946956",
    syntax_string = "#287F52",
    syntax_constant = "#A03071",
    syntax_builtin = "#187F83",
    syntax_attribute = "#925174",

    -- Soft ceramic wash tints (12-15% mix on #FAFAF7 for diffs & diagnostics)
    diff_add = "#E6EFE7",
    diff_change = "#F3ECE0",
    diff_delete = "#F5E5E1",
    diff_text = "#D2E4D5",
    search_bg = "#EFE3D3",
    cur_search_bg = "#9E5A3C",
    diag_error_bg = "#F5E5E1",
    diag_warn_bg = "#F3ECE0",
    diag_info_bg = "#E4ECF2",
    diag_hint_bg = "#E3EEEE",
  }
end

return M
