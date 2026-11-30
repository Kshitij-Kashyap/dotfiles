require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Move the current whole line up/down (VS Code style)
local function move_line(direction)
  local target = vim.fn.line "." + direction
  if target < 1 or target > vim.fn.line "$" then
    return false
  end
  vim.cmd(direction > 0 and "move .+1" or "move .-2")
  return true
end

local function move_line_insert(direction)
  local col = vim.fn.col "."
  vim.cmd "stopinsert"
  if move_line(direction) then
    local max_col = vim.fn.col "$" - 1
    vim.api.nvim_win_set_cursor(0, { vim.fn.line ".", math.min(col - 1, max_col) })
  end
  vim.cmd "startinsert"
end

map("n", "<A-Up>", function()
  move_line(-1)
end, { desc = "Move line up" })
map("n", "<A-Down>", function()
  move_line(1)
end, { desc = "Move line down" })
map("i", "<A-Up>", function()
  move_line_insert(-1)
end, { desc = "Move line up (insert mode)" })
map("i", "<A-Down>", function()
  move_line_insert(1)
end, { desc = "Move line down (insert mode)" })

-- Original Keybinds
-- Toggle relative/absolute/hybrid numbers
map("n", "<leader>n", ":set rnu!<CR>", { desc = "Toggle relative numbers" })
map("n", "<leader>N", ":set nu!<CR>", { desc = "Toggle absolute numbers" })
map("n", "<leader>nn", function()
  if vim.opt.relativenumber:get() then
    vim.opt.relativenumber = false
    vim.opt.number = true
    vim.notify("Absolute numbers only")
  else
    vim.opt.relativenumber = true
    vim.opt.number = true
    vim.notify("Hybrid numbers (absolute + relative)")
  end
end, { desc = "Toggle between absolute and hybrid numbers" })

-- Ctrl+S to save in all modes; format explicitly in insert mode
map("n", "<C-s>", ":w<CR>", { desc = "Save file" })
map("i", "<C-s>", function()
  vim.cmd "stopinsert"
  require("conform").format { async = false, timeout_ms = 2000, lsp_fallback = true }
  vim.b.conform_disable = true
  local ok, err = pcall(vim.cmd, "write")
  vim.b.conform_disable = nil
  if not ok then
    vim.notify(err, vim.log.levels.ERROR)
  end
  vim.cmd "startinsert"
end, { desc = "Format and save file" })
map("v", "<C-s>", "<Esc>:w<CR>", { desc = "Save file" })

-- New File mapping
map("n", "<leader>nv", "<cmd>ene | startinsert<cr>", { desc = "New File" })

-- Static keybind cheat sheet
map("n", "<leader>?", "<cmd>edit ~/.config/nvim/KEYBINDS.md<cr>", { desc = "Open keybind cheat sheet" })

-- Diagnostics / TODOs
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Trouble diagnostics" })
map("n", "<leader>xw", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Trouble buffer diagnostics" })
map("n", "<leader>xt", "<cmd>TodoTelescope<cr>", { desc = "Find TODO comments" })
map("n", "<leader>xT", "<cmd>TodoQuickFix<cr>", { desc = "TODOs in quickfix" })

-- Conform formatting (NvChad also maps <leader>fm; make it async and add an alias)
map({ "n", "x" }, "<leader>fm", function()
  require("conform").format { async = true, lsp_fallback = true }
end, { desc = "Format file" })
map("n", "<leader>F", function()
  require("conform").format { async = true, lsp_fallback = true }
end, { desc = "Format file" })

-- Outline, git diffs, focus, docstrings
map("n", "<leader>o", "<cmd>AerialToggle<cr>", { desc = "Toggle code outline" })
map("n", "<leader>dv", "<cmd>DiffviewOpen<cr>", { desc = "Git diff view" })
map("n", "<leader>df", "<cmd>DiffviewFileHistory<cr>", { desc = "Git file history" })
map("n", "<leader>z", "<cmd>ZenMode<cr>", { desc = "Zen mode" })
map("n", "<leader>ng", "<cmd>Neogen<cr>", { desc = "Generate docstring" })

-- Harpoon: quick file marks
map("n", "<leader>a", function()
  require("harpoon"):list():add()
end, { desc = "Harpoon add file" })
map("n", "<leader>A", function()
  local harpoon = require "harpoon"
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon quick menu" })
for i = 1, 4 do
  map("n", "<leader>" .. i, function()
    require("harpoon"):list():select(i)
  end, { desc = "Harpoon file " .. i })
end
