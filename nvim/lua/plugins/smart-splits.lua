return {
  {
    "mrjones2014/smart-splits.nvim",
    -- Pinned to v2: v3 removed all multiplexer backends from core, so it no
    -- longer sets IS_NVIM and wezterm grabs <C-h/j/k/l>. Moving to v3 needs
    -- smart-splits-nvim/backend-wezterm on both the nvim and wezterm sides.
    tag = "v2.1.1-final",
    -- Must load eagerly: plugin/smart-splits.lua runs on startup and sets the
    -- IS_NVIM wezterm user var, which the wezterm side uses to decide whether to
    -- pass <C-h/j/k/l> through to nvim. Lazy-loading via `keys` never sets it,
    -- so wezterm grabs the keys for its own pane navigation instead.
    lazy = false,
    keys = {
      {
        "<C-h>",
        function()
          require("smart-splits").move_cursor_left()
        end,
        desc = "Move to left window",
      },
      {
        "<C-l>",
        function()
          require("smart-splits").move_cursor_right()
        end,
        desc = "Move to right window",
      },
      {
        "<C-j>",
        function()
          require("smart-splits").move_cursor_down()
        end,
        desc = "Move to below window",
      },
      {
        "<C-k>",
        function()
          require("smart-splits").move_cursor_up()
        end,
        desc = "Move to above window",
      },
    },
  },
}
