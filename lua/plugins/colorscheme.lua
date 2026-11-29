-- Theme/Colorscheme
-- Kanagawa Theme (Custom Colors - More Vibrant Text)
-- Colors are set by role (colors.theme.wave.*) so every highlight group built from that role
-- picks them up; `overrides` handles the few groups set directly.
-- Roles: https://github.com/rebelot/kanagawa.nvim/blob/master/lua/kanagawa/themes.lua
return {
  'rebelot/kanagawa.nvim',
  lazy = false,    -- Load immediately when Neovim starts
  priority = 1000, -- Load before other plugins to ensure colorscheme is set first
  opts = {
    background = { dark = "wave" },
    colors = {
      theme = {
        wave = {
          ui = {
            -- TEXT
            fg         = "#FFFBF0", -- main text
            fg_dim     = "#E8E5D4", -- dimmer text (statusline, inactive bits)

            -- BACKGROUNDS (darkest to lightest)
            bg_m3      = "#161616", -- deepest background
            bg_m2      = "#161616",
            bg_m1      = "#1a1a1a",
            bg_dim     = "#161616",
            bg         = "#181818", -- main editor background
            bg_p1      = "#2A2A2A", -- cursorline, lighter areas
            bg_p2      = "#363636", -- even lighter areas
            bg_gutter  = "#181818", -- sign/number column (matches editor bg)
            nontext    = "#545454", -- end-of-buffer ~, listchars
            whitespace = "#545454",

            special    = "#A599C7",
            bg_search  = "#4c4464",
            bg_visual  = "#322C47",

            -- POPUP MENU (completion)
            pmenu = {
              bg       = "#322C47",
              bg_sel   = "#4c4464",
              bg_sbar  = "#322C47",
              bg_thumb = "#4c4464",
            },
            -- FLOATING WINDOWS (hover, diagnostics, telescope)
            float = {
              fg        = "#F9E7C0",
              bg        = "#1F1F1F",
              fg_border = "#F9E7C0",
              bg_border = "#1F1F1F",
            },
          },

          -- SYNTAX HIGHLIGHTING
          syn = {
            keyword    = "#C7A8FF",
            statement  = "#C7A8FF",
            fun        = "#D3C1FF", -- functions
            type       = "#9BC6FF",
            variable   = "#A599C7", -- every variable; set to "none" to use plain text color
            parameter  = "#ABC8E8",
            string     = "#8FD4FF",
            number     = "#88CCFF",
            comment    = "#A8DD6C", -- your other comment color was "#8B8B8B" (grey)
            constant   = "#B3996E",
            operator   = "#D8BA83",
            regex      = "#FFFF66", -- escape sequences (\n) and regex
            punct      = "#FF6B70", -- delimiters: brackets, commas
            special1   = "#FFB855", -- special characters, builtins
            special2   = "#FF7A8C", -- attributes, preprocessor
            deprecated = "#8A9999", -- inactive/disabled code
          },

          -- DIAGNOSTICS
          diag = {
            error   = "#E82424",
            warning = "#FF9E3B",
            info    = "#7E9CD8",
            hint    = "#7FB4CA",
          },

          -- GIT SIGNS (gutter added/removed/changed)
          vcs = {
            added   = "#76A56A",
            removed = "#C34043",
            changed = "#DCA561",
          },
        },
      },
    },
    overrides = function()
      return {
        -- HTML/XML tags
        ["@tag"]           = { fg = "#FF99B8" },
        ["@tag.attribute"] = { fg = "#FF7A8C" },

        -- High-contrast git diffs
        DiffAdd    = { fg = "#00FF00", bg = "#005500" }, -- added lines
        DiffDelete = { fg = "#FF0000", bg = "#550000" }, -- deleted lines
        DiffChange = { fg = "#CCCCCC", bg = "#555555" }, -- changed lines
        DiffText   = { fg = "#00FF00", bg = "#005500" }, -- changed text within a line
      }
    end,
  },
  config = function(_, opts)
    require('kanagawa').setup(opts)
    vim.cmd("colorscheme kanagawa")
  end
}




-- Kanagawa Theme (Original)
--[[ return {
   -- https://github.com/rebelot/kanagawa.nvim
   'rebelot/kanagawa.nvim', -- You can replace this with your favorite colorscheme
   lazy = false, -- We want the colorscheme to load immediately when starting Neovim
   priority = 1000, -- Load the colorscheme before other non-lazy-loaded plugins
   opts = {
     -- Replace this with your scheme-specific settings or remove to use the defaults
     -- transparent = true,
     background = {
       -- light = "lotus",
       dark = "wave", -- "wave, dragon"
     },
   },
   config = function(_, opts)
     require('kanagawa').setup(opts) -- Replace this with your favorite colorscheme
     vim.cmd("colorscheme kanagawa-wave") -- Replace this with your favorite colorscheme
   end
 } ]]--
