require("config.lazy")
require("config.set")
require("config.remap")
require("config.buffer")
require("config.panes")
require("config.terminal")
require("config.lsp")


vim.opt.termguicolors = true

local function set_italics()
  local function safe_italic(group)
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    if vim.tbl_isempty(hl) then
      return
    end

    vim.api.nvim_set_hl(0, group, vim.tbl_extend("force", hl, {
      italic = true,
    }))
  end

  local keyword_groups = {
    -- Vim syntax groups
    "Keyword",
    "Conditional",
    "Repeat",
    "Statement",
    "Exception",
    "Include",
    "Structure",
    "StorageClass",
    "Typedef",
    "Label",
    -- Treesitter keyword captures
    "@keyword",
    "@keyword.conditional",
    "@keyword.conditional.ternary",
    "@keyword.coroutine",
    "@keyword.debug",
    "@keyword.directive",
    "@keyword.directive.define",
    "@keyword.exception",
    "@keyword.function",
    "@keyword.import",
    "@keyword.modifier",
    "@keyword.operator",
    "@keyword.repeat",
    "@keyword.return",
    "@keyword.type",
    -- LSP semantic tokens
    "@lsp.type.keyword",
  }

  for _, group in ipairs(keyword_groups) do
    safe_italic(group)
  end
end

vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
  callback = function()
    set_italics()
    vim.schedule(set_italics)
  end,
})

vim.cmd.colorscheme("tokyonight")
