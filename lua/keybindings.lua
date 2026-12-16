vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
-- Diagnostic keymaps
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Go to previous [D]iagnostic message' })
vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Go to next [D]iagnostic message' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic [E]rror messages' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '<C-Up>', ':resize +5<CR>', { desc = 'Increase window height' })
vim.keymap.set('n', '<C-Down>', ':resize -5<CR>', { desc = 'Decrease window height' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +5<CR>', { desc = 'Increase window width' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -5<CR>', { desc = 'Decrease window width' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Center cursor after moving up half-page' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Center cursor after moving down half-page' })
vim.keymap.set('n', '<C-b>', '<C-b>zz', { desc = 'Center cursor after moving up full page' })
vim.keymap.set('n', '<C-f>', '<C-f>zz', { desc = 'Center cursor after moving down full page' })
vim.keymap.set('n', "<leader>'", '`', { noremap = true, silent = true, desc = 'Jump to mark (Backtick)' })
vim.keymap.set('n', '<leader>fb', ':Telescope file_browser<CR>', { desc = 'Open file browser' })
vim.keymap.set('n', '<leader>lb', ':Telescope buffers<CR>', { desc = 'Open buffer list' })
vim.keymap.set('n', '<leader>d<CR>', ':lua require("neogen").generate()<CR>', { desc = 'Generate [D]ocstring' })
vim.keymap.set('n', '<F4>', ':let @+ = expand("%:p")<CR>', { desc = 'Copy full path of current buffer to clipboard' })
vim.keymap.set('n', '<leader>nh', ':Gitsigns next_hunk<CR>', { desc = 'Gitsigns [N]ext_[H]unk' })
vim.keymap.set('n', '<leader>ph', ':Gitsigns prev_hunk<CR>', { desc = 'Gitsigns [P]rev_[H]unk' })
vim.keymap.set('n', '<leader>th', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle Inlay Hints' })
vim.keymap.set('n', '<leader>vh', ':Gitsigns preview_hunk<CR>', { desc = 'Gitsigns pre[V]iew [H]unk' })

-- LLM integration keybindings (<leader>a for 'AI')
vim.keymap.set({ 'n', 'v' }, '<leader>ac', ':CodeCompanionChat Toggle<CR>', { silent = true, desc = 'Toggle [A]I [C]hat' })
vim.keymap.set({ 'n', 'v' }, '<leader>aa', ':CodeCompanionActions<CR>', { silent = true, desc = 'Open [A]I [A]ctions' })
vim.keymap.set({ 'n', 'v' }, '<leader>ai', ':CodeCompanion<CR>', { silent = true, desc = 'Open [A]I [I]nline prompt' })
vim.keymap.set('v', '<leader>ad', ':CodeCompanionChat Add<CR>', { silent = true, desc = '[A]dd selection to AI [C]hat' })
vim.keymap.set({ 'n', 'v' }, '<leader>ar', ':CodeCompanionCodeReview<CR>', { silent = true, desc = '[A]i code [R]eview mode' })
