return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  build = "make tiktoken", -- opsional
  config = function()
    local chat = require("CopilotChat")

    chat.setup({
      model = "gpt-4o", -- model yang didukung Copilot
      temperature = 0.2,
      window = { layout = "float", border = "rounded" },
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>cc", "<cmd>CopilotChatToggle<CR>", { desc = "Toggle Copilot Chat" })
    vim.keymap.set("n", "<leader>co", "<cmd>CopilotChatOpen<CR>", { desc = "Open Copilot Chat" })
    vim.keymap.set("n", "<leader>cq", function()
      local input = vim.fn.input("Chat: ")
      if input ~= "" then
        chat.ask(input, { selection = require("CopilotChat.select").buffer })
      end
    end, { desc = "Quick CopilotChat Query" })
  end,
}
