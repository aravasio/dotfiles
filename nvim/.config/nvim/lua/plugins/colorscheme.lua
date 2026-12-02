-- Monokai Boosted colorscheme (alitoh)
-- Base: monokai-pro (style machine) + overrides con los tokens canónicos
-- de ~/dotfiles/theme-forge/.config/theme-forge/PALETTE.md
-- Regla: los overrides se re-aplican en cada ColorScheme event, así nunca
-- los pisa la re-aplicación del scheme.

return {
  {
    "loctvl842/monokai-pro.nvim",
    priority = 1000, -- cargar primero
    lazy = false,
    opts = { style = "machine" },
    config = function(_, opts)
      require("monokai-pro").setup(opts)
      vim.cmd.colorscheme("monokai-pro")

      local H = vim.api.nvim_set_hl
      local function boosted()
        -- ===== Base =====
        H(0, "Normal", { fg = "#d8d8c8", bg = "#16161a" })
        H(0, "NormalFloat", { fg = "#d8d8c8", bg = "#232526" })
        H(0, "NormalNC", { fg = "#a6a696", bg = "#16161a" })
        H(0, "EndOfBuffer", { fg = "#16161a", bg = "#16161a" })
        H(0, "SignColumn", { bg = "#16161a" })
        H(0, "Folded", { fg = "#a6a696", bg = "#232526" })
        H(0, "CursorLine", { bg = "#232526" })
        H(0, "CursorColumn", { bg = "#232526" })
        H(0, "LineNr", { fg = "#6f6b57" })
        H(0, "CursorLineNr", { fg = "#ff6ac1" })
        H(0, "Visual", { bg = "#3d3f3a" })
        H(0, "VisualNOS", { bg = "#3d3f3a" })
        H(0, "Search", { fg = "#16161a", bg = "#ffdc3d" })
        H(0, "IncSearch", { fg = "#16161a", bg = "#ff6ac1" })
        H(0, "MatchParen", { fg = "#ffdc3d", bg = "#4a3f52" })
        H(0, "Error", { fg = "#ff2d6f" })
        H(0, "ErrorMsg", { fg = "#ff2d6f" })
        H(0, "WarningMsg", { fg = "#ffa41f" })
        H(0, "Question", { fg = "#a6f024" })
        H(0, "Title", { fg = "#fdfdf0" })
        H(0, "Directory", { fg = "#46d9f0" })
        H(0, "WinSeparator", { fg = "#3d3f3a" })
        H(0, "Conceal", { fg = "#a6a696" })
        H(0, "Pmenu", { fg = "#d8d8c8", bg = "#232526" })
        H(0, "PmenuSel", { fg = "#16161a", bg = "#ff6ac1" })
        H(0, "PmenuThumb", { bg = "#4a3f52" })
        H(0, "PmenuSbar", { bg = "#232526" })
        H(0, "SpellBad", { fg = "#ff2d6f" })
        H(0, "SpellCap", { fg = "#ffa41f" })
        H(0, "SpellRare", { fg = "#ae81ff" })
        H(0, "SpellLocal", { fg = "#46d9f0" })

        -- ===== LSP / diagnostics =====
        H(0, "DiagnosticError", { fg = "#ff2d6f" })
        H(0, "DiagnosticWarn", { fg = "#ffa41f" })
        H(0, "DiagnosticInfo", { fg = "#48b8ff" })
        H(0, "DiagnosticHint", { fg = "#46d9f0" })
        H(0, "DiagnosticOk", { fg = "#a6f024" })
        H(0, "DiagnosticUnderlineError", { sp = "#ff2d6f", undercurl = true })
        H(0, "DiagnosticUnderlineWarn", { sp = "#ffa41f", undercurl = true })
        H(0, "DiagnosticUnderlineInfo", { sp = "#48b8ff", undercurl = true })
        H(0, "DiagnosticUnderlineHint", { sp = "#46d9f0", undercurl = true })

        -- ===== Git =====
        H(0, "DiffAdd", { fg = "#a6f024", bg = "#232526" })
        H(0, "DiffChange", { fg = "#ffa41f", bg = "#232526" })
        H(0, "DiffDelete", { fg = "#ff2d6f", bg = "#232526" })
        H(0, "DiffText", { fg = "#ffdc3d", bg = "#232526" })
        H(0, "GitSignsAdd", { fg = "#a6f024" })
        H(0, "GitSignsChange", { fg = "#ffa41f" })
        H(0, "GitSignsDelete", { fg = "#ff2d6f" })

        -- ===== Treesitter (grupos @ del core de nvim 0.12) =====
        H(0, "@comment", { fg = "#a6a696" })
        H(0, "@string", { fg = "#a6f024" })
        H(0, "@string.escape", { fg = "#ffdc3d" })
        H(0, "@number", { fg = "#ffa41f" })
        H(0, "@boolean", { fg = "#ffa41f" })
        H(0, "@constant", { fg = "#ffa41f" })
        H(0, "@function", { fg = "#ffdc3d" })
        H(0, "@function.method", { fg = "#ffdc3d" })
        H(0, "@type", { fg = "#46d9f0" })
        H(0, "@type.definition", { fg = "#46d9f0" })
        H(0, "@keyword", { fg = "#ff6ac1" })
        H(0, "@keyword.return", { fg = "#ff6ac1" })
        H(0, "@operator", { fg = "#86f4ff" })
        H(0, "@variable", { fg = "#d8d8c8" })
        H(0, "@variable.parameter", { fg = "#ae81ff" })
        H(0, "@property", { fg = "#46d9f0" })
        H(0, "@include", { fg = "#ae81ff" })
        H(0, "@preproc", { fg = "#ae81ff" })
        H(0, "@error", { fg = "#ff2d6f" })
        H(0, "@punctuation.delimiter", { fg = "#a6a696" })
        H(0, "@punctuation.bracket", { fg = "#a6a696" })
        H(0, "@label", { fg = "#ffdc3d" })
        H(0, "@tag", { fg = "#ff6ac1" })
        H(0, "@tag.attribute", { fg = "#46d9f0" })
        H(0, "@constructor", { fg = "#ffdc3d" })
        H(0, "@macro", { fg = "#ae81ff" })
        H(0, "@text.title", { fg = "#ff6ac1" })
        H(0, "@text.strong", { fg = "#fdfdf0" })
        H(0, "@text.uri", { fg = "#46d9f0", underline = true })
        H(0, "@text.literal", { fg = "#a6f024" })
        H(0, "@text.reference", { fg = "#ae81ff" })

        -- ===== Telescope =====
        H(0, "TelescopeBorder", { fg = "#3d3f3a" })
        H(0, "TelescopePromptBorder", { fg = "#ff6ac1" })
        H(0, "TelescopePromptNormal", { bg = "#232526" })
        H(0, "TelescopeResultsNormal", { bg = "#16161a" })
        H(0, "TelescopePreviewNormal", { bg = "#16161a" })
        H(0, "TelescopeSelection", { fg = "#ff6ac1", bg = "#4a3f52" })
        H(0, "TelescopeSelectionCaret", { fg = "#ff6ac1" })

        -- ===== BufferLine (tabs) =====
        H(0, "BufferLineFill", { bg = "#232526" })
        H(0, "BufferLineBuffer", { bg = "#232526", fg = "#a6a696" })
        H(0, "BufferLineBufferVisible", { bg = "#232526", fg = "#a6a696" })
        H(0, "BufferLineBufferSelected", { bg = "#232526", fg = "#fdfdf0" })
        H(0, "BufferLineIndicatorSelected", { fg = "#ff6ac1" })
        H(0, "BufferLineSeparator", { fg = "#232526", bg = "#232526" })

        -- ===== statusline (mini.statusline) =====
        H(0, "MiniStatuslineNormal", { fg = "#d8d8c8", bg = "#232526" })
        H(0, "MiniStatuslineInsert", { fg = "#16161a", bg = "#ff6ac1" })
        H(0, "MiniStatuslineVisual", { fg = "#16161a", bg = "#ae81ff" })
        H(0, "MiniStatuslineReplace", { fg = "#16161a", bg = "#ffa41f" })
        H(0, "MiniStatuslineCommand", { fg = "#16161a", bg = "#48b8ff" })
        H(0, "MiniStatuslineInactive", { fg = "#a6a696", bg = "#16161a" })

        -- ===== WhichKey =====
        H(0, "WhichKey", { fg = "#ff6ac1" })
        H(0, "WhichKeyGroup", { fg = "#46d9f0" })
        H(0, "WhichKeyDesc", { fg = "#d8d8c8" })
        H(0, "WhichKeySeparator", { fg = "#3d3f3a" })
        H(0, "WhichKeyBorder", { fg = "#3d3f3a" })

        -- ===== nvim-cmp =====
        H(0, "CmpItemKindText", { fg = "#a6a696" })
        H(0, "CmpItemKindMethod", { fg = "#ff6ac1" })
        H(0, "CmpItemKindFunction", { fg = "#ffdc3d" })
        H(0, "CmpItemKindConstructor", { fg = "#ffdc3d" })
        H(0, "CmpItemKindField", { fg = "#46d9f0" })
        H(0, "CmpItemKindProperty", { fg = "#46d9f0" })
        H(0, "CmpItemKindVariable", { fg = "#d8d8c8" })
        H(0, "CmpItemKindClass", { fg = "#ffa41f" })
        H(0, "CmpItemKindInterface", { fg = "#46d9f0" })
        H(0, "CmpItemKindModule", { fg = "#ae81ff" })
        H(0, "CmpItemKindKeyword", { fg = "#ff6ac1" })
        H(0, "CmpItemKindSnippet", { fg = "#ffdc3d" })
        H(0, "CmpItemKindValue", { fg = "#a6f024" })
        H(0, "CmpItemKindConstant", { fg = "#ffa41f" })
        H(0, "CmpItemMenu", { fg = "#a6a696" })
      end

      boosted()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = boosted })
    end,
  },
}
