-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "tokyonight",
  transparency = true,

  -- Transparency removes backgrounds, so brighten the foregrounds that matter most.
  hl_override = {
    LineNr = { fg = "blue" },
    CursorLineNr = { fg = "orange", bold = true },
    NvDashButtons = { fg = "cyan", bold = true },
    NvDashAscii = { fg = "blue" },
    NvDashFooter = { fg = "green" },
    WhichKeySeparator = { fg = "cyan" },
    WhichKeyDesc = { fg = "white" },
  },
}

M.nvdash = {
  load_on_startup = true,
  header = {
    "",
    "",
    "",
    "",
    "",
    "⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿",
    "⡇⣶⠆⣴⣶⡶⢠⡖⡴⣴⠂⢄⣒⡂⡶⣐⣒⣒⣒⡂⢲⡆⢲⣦⠐⣶⣶⣶⣶⣶⠀⡔⣶⣶⣶⡶⢠⣶⡀⡆⣶⡶⠶⡀⢢⢶⡖⡀⠄⡲⣶⣶⣖⡆⠠⢰⣶⣆⢶⡄⢲⢸",
    "⡇⡟⡆⣿⣿⡇⣾⠃⣿⠃⢢⣿⣿⡇⣧⣿⣿⣿⣿⣷⡀⣿⢠⢻⣆⠜⣿⣿⣯⣿⡇⢧⢻⠛⣿⢃⣾⣿⡅⢧⣶⣿⣿⣿⣔⠕⠳⢳⡌⢄⠙⣿⣿⡼⢂⢃⢿⣿⡜⡇⣇⢸",
    "⡇⢇⡇⣿⣿⠀⣿⠸⡟⢀⣿⣿⣿⣇⢸⣿⣿⣿⣿⣿⣧⡸⣇⣧⢿⣄⠸⣿⣿⣻⣿⢸⡜⡤⣿⢸⣿⣿⠇⣸⣿⣿⣿⣿⣿⣧⣻⡄⢿⣄⠄⠘⣿⣿⣼⡘⢸⣿⡇⡇⢸⢸",
    "⡇⢸⡇⠟⣿⠀⡟⠀⢁⣾⣿⡿⢿⣛⡸⠿⠯⠿⣿⣛⡿⣷⣝⢞⢷⡙⢦⠈⢿⣿⣿⡀⣷⡄⠞⣾⣿⡿⣰⣿⣿⣿⡿⣿⣻⠿⠯⠿⠦⣝⢳⠄⠈⢿⡆⡇⢺⣿⡇⣇⢸⢸",
    "⡇⢸⡇⠠⣿⡀⡇⢀⣿⠿⠉⠈⠁⢀⣀⠀⠀⠀⠀⠀⠉⠓⢿⣯⣏⠻⣦⣕⠄⠙⢿⣧⠘⣿⣦⣻⣿⣿⣿⣿⣿⠗⠋⠁⠀⣀⠀⠀⠀⠀⠀⠉⠐⠀⠃⡃⢸⣿⡇⢸⢸⣸",
    "⡇⡘⣿⠀⢺⡇⠃⢈⠁⠀⢠⣴⠀⣬⡍⠀⠀⠀⢠⣦⠀⣤⡐⢌⢿⣷⣬⣻⢷⣥⣀⠘⠳⡘⣿⣿⣿⣿⣿⠟⠅⣠⡔⢀⣬⡅⠀⠀⠀⣰⣦⠰⣤⠀⠀⠁⢸⡿⢀⡟⣿⢸",
    "⡇⡇⣿⡆⠈⢿⡀⢾⣿⣄⠸⣿⠸⣿⣧⠀⠀⢀⣾⣯⠶⢿⣿⣾⣿⣿⣿⣿⣿⣿⣿⣿⣶⣬⣌⣻⣿⣿⣿⣿⣴⣿⣧⢸⣿⣇⠀⠀⣠⣿⡷⠶⡟⢀⣾⠃⣾⠃⣼⠃⣿⢸",
    "⡇⣇⠿⣷⠐⡌⢧⠸⣿⣿⣷⢽⠣⠹⢿⣿⣿⡿⠿⢋⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡂⠹⠿⣿⣿⣿⠿⠣⣪⢵⣿⠇⣸⠃⢠⡟⣰⣿⢸",
    "⡇⣿⢠⣿⡇⢹⡆⢣⢹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⣴⠁⢰⢸⢱⢸⣿⢸",
    "⡇⣿⡼⢹⣿⡀⢻⣮⡂⠻⣿⣿⣿⡿⣽⣟⡾⣷⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣻⢯⡿⣽⣿⣿⠟⠑⢠⡆⠐⠇⠎⣾⣿⢸",
    "⣷⣶⣶⣶⣶⣶⣶⣶⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣶⣶⣶⣶⣶⣶⣶⣾",
  },
  buttons = {
    { txt = "  Find File", keys = "ff", cmd = "Telescope find_files", hl = "NvDashButtons", no_gap = true },
    { txt = "  New File", keys = "fn", cmd = "ene | startinsert", hl = "NvDashButtons", no_gap = true },
    { txt = "  Recent Files", keys = "fo", cmd = "Telescope oldfiles", hl = "NvDashButtons", no_gap = true },
    { txt = "󰈭  Find Word", keys = "fw", cmd = "Telescope live_grep", hl = "NvDashButtons", no_gap = true },
    { txt = "󱥚  Themes", keys = "th", cmd = "lua require('nvchad.themes').open()", hl = "NvDashButtons", no_gap = true },
    { txt = "  Mappings", keys = "ch", cmd = "NvCheatsheet", hl = "NvDashButtons", no_gap = true },

    { txt = "  Diagnostics", keys = "xx", cmd = "Trouble diagnostics toggle", hl = "NvDashButtons", no_gap = true },
    { txt = "  TODOs", keys = "xt", cmd = "TodoTelescope", hl = "NvDashButtons", no_gap = true },
    { txt = "  Format File", keys = "fm", cmd = "lua require('conform').format({ async = true, lsp_fallback = true })", hl = "NvDashButtons", no_gap = true },
    { txt = "  OpenCode", keys = "oc", cmd = "Opencode", hl = "NvDashButtons", no_gap = true },
    { txt = "  LSP Info", keys = "li", cmd = "checkhealth vim.lsp", hl = "NvDashButtons", no_gap = true },
    { txt = "  Mason", keys = "ms", cmd = "Mason", hl = "NvDashButtons", no_gap = true },
    { txt = "  Checkhealth", keys = "hc", cmd = "checkhealth", hl = "NvDashButtons", no_gap = true },
    { txt = "  Terminal", keys = "tm", cmd = "lua require('nvchad.term').toggle({ pos = 'float', id = 'floatTerm' })", hl = "NvDashButtons", no_gap = true },
    { txt = "  Git Status", keys = "gs", cmd = "Telescope git_status", hl = "NvDashButtons", no_gap = true },
    { txt = "  Lazy", keys = "lz", cmd = "Lazy", hl = "NvDashButtons", no_gap = true },

    { txt = "  Outline", keys = "ot", cmd = "AerialToggle", hl = "NvDashButtons", no_gap = true },
    { txt = "  Git Diff", keys = "dv", cmd = "DiffviewOpen", hl = "NvDashButtons", no_gap = true },
    { txt = "  Zen Mode", keys = "zm", cmd = "ZenMode", hl = "NvDashButtons", no_gap = true },

    { txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
    {
      txt = function()
        local stats = require("lazy").stats()
        return "  Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. math.floor(stats.startuptime) .. " ms"
      end,
      hl = "NvDashFooter",
      no_gap = true,
      content = "fit",
    },
    { txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
  },
}
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
