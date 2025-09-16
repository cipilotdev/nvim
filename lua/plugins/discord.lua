return {
  "andweeb/presence.nvim",
  config = function()
    require("presence").setup({
      auto_update = true,
      neovim_image_text = "Ngoding bang",
      main_image = "neovim",
      client_id = "793271441293967371", -- default client id
      log_level = nil,
      debounce_timeout = 10,
      enable_line_number = false,
      buttons = true,
      show_time = true,
      -- Lo bisa tambahin callback buat kustomisasi info di Discord
      editing_text = "Ngoprek %s",
      file_explorer_text = "Nyari file di %s",
      git_commit_text = "Commit-an di %s",
      plugin_manager_text = "Setup plugin",
      reading_text = "Ngebaca %s",
      workspace_text = "Lagi di %s",
    })
  end,
}
