vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
vim.keymap.set("n", "<leader>W", "<cmd>w!<cr>", { desc = "Force save file" })

local function run_file()
  local ft = vim.bo.filetype
  local file = vim.fn.expand("%:p")
  local term_cmd = ""

  if ft == "python" then
    term_cmd = "python3 " .. file
  elseif ft == "java" then
    -- compile + run Java
    term_cmd = "javac " .. file .. " && java " .. vim.fn.expand("%:t:r")
  elseif ft == "cpp" then
    -- compile + run C++
    term_cmd = "g++ -std=c++17 "
      .. file
      .. " -o /tmp/"
      .. vim.fn.expand("%:t:r")
      .. " && /tmp/"
      .. vim.fn.expand("%:t:r")
  else
    print("Filetype " .. ft .. " not supported")
    return
  end

  vim.cmd("botright split | terminal " .. term_cmd)
end

vim.keymap.set("n", "<leader>r", run_file, { desc = "Compile & Run File" })
