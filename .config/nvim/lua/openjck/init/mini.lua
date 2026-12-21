-- Install mini.nvim from its stable branch.
--
-- https://github.com/echasnovski/mini.nvim?tab=readme-ov-file#installation
--
-- Do not format this code with stylua because this code comes verbatim
-- from the mini.nvim repo, and formatting would make diffs of future changes
-- more difficult to read.
--
-- stylua: ignore start
local path_package = vim.fn.stdpath('data') .. '/site'
local mini_path = path_package .. '/pack/deps/start/mini.nvim'
if not vim.uv.fs_stat(mini_path) then
  vim.cmd('echo "Installing `mini.nvim`" | redraw')
  local clone_cmd = {
    'git', 'clone', '--filter=blob:none', '--branch', 'stable',
    'https://github.com/nvim-mini/mini.nvim', mini_path
  }
  vim.fn.system(clone_cmd)
  vim.cmd('packadd mini.nvim | helptags ALL')
  vim.cmd('echo "Installed `mini.nvim`" | redraw')
end
-- stylua: ignore end
