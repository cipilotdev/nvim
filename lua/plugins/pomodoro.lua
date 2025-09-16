return {
  {
    "epwalsh/pomo.nvim",
    opts = {
      -- default durations (menit)
      work_duration = 25,
      break_duration = 5,
      long_break_duration = 15,
      long_break_interval = 4, -- after every 4 work sessions

      statusline = true,
    },
    config = function(_, opts)
      require("pomo").setup(opts)

      vim.keymap.set("n", "<leader>ps", ":TimerSession Pomodoro<CR>", { desc = "Start Pomodoro Session" })
      vim.keymap.set("n", "<leader>pt", ":TimerStart 25m Work<CR>", { desc = "Start 25m Work Timer" })
      vim.keymap.set("n", "<leader>pb", ":TimerStart 5m Break<CR>", { desc = "Start 5m Break Timer" })
      vim.keymap.set("n", "<leader>pp", ":TimerPause<CR>", { desc = "Pause Timer" })
      vim.keymap.set("n", "<leader>pr", ":TimerResume<CR>", { desc = "Resume Timer" })
      vim.keymap.set("n", "<leader>pss", ":TimerStop<CR>", { desc = "Stop Timer" })
    end,
  },
}
