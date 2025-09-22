-- ~/.config/nvim/lua/config/options.lua
vim.opt.number = true          -- Номера строк
vim.opt.relativenumber = true  -- Относительные номера
vim.opt.tabstop = 4            -- Размер табуляции
vim.opt.shiftwidth = 4         -- Размер отступа
vim.opt.expandtab = true       -- Пробелы вместо табов
vim.opt.smartindent = true     -- Умные отступы

vim.opt.wrap = false           -- Не переносить строки
vim.opt.ignorecase = true      -- Игнорировать регистр при поиске
vim.opt.smartcase = true       -- Умный регистр

vim.opt.termguicolors = true   -- True colors
vim.opt.signcolumn = "yes"     -- Всегда показывать знаковую колонку

-- Настройка диагностики (ошибок)
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
})
