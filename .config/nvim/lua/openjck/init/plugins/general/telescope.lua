-- The mini.nvim project offers a fuzzy finder (mini.fuzzy) and picker
-- (mini.pick) which together appear to be capable of solving the same problems
-- telescope does. It may even be possible to create a custom picker for my
-- dotfiles, as I do with telescope. However, I prefer the way telescope
-- appears, especially its multi-pane interface, I love all the much more
-- comprehensive set of pickers it provides (run :Telescope to see them), and
-- it's just more fun! I had been wanting to use telescope for a while.
MiniDeps.add({
  source = "nvim-telescope/telescope.nvim",
  depends = {
    -- Recommended
    "BurntSushi/ripgrep",
    "sharkdp/fd",

    -- Strongly recommended
    {
      source = "nvim-telescope/telescope-fzf-native.nvim",
      hooks = {
        post_checkout = function(context)
          vim.cmd("cd " .. context.path .. " && make")
        end,
      },
    },

    -- Required
    "nvim-lua/plenary.nvim",
  },
})
