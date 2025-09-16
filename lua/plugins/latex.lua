return {
  {
    "lervag/vimtex",
    ft = { "tex" }, -- hanya load pas buka file .tex
    -- jangan terlalu lazy load VimTeX karena beberapa fitur mungkin delay / tidak jalan jika terlalu late
    lazy = false,
    config = function()
      -- Set flavor kalau perlu (latex, plaintex, etc)
      vim.g.tex_flavor = "latex"

      -- Metode viewer PDF, ganti sesuai yang lo pakai: zathura, okular, skim, etc
      vim.g.vimtex_view_method = "zathura"
      -- kalau mau PDF viewer umum
      -- vim.g.vimtex_view_general_viewer = "zathura"

      -- Compiler: biasanya latexmk, bisa diganti jika lo butuh engine lain
      vim.g.vimtex_compiler_method = "latexmk"

      -- Opsi tambahan ke latexmk, misal pdf + shell escape
      vim.g.vimtex_compiler_latexmk = {
        executable = "latexmk",
        options = {
          "-pdf",
          "-interaction=nonstopmode",
          "-synctex=1",
          "-shell-escape",
        },
      }

      -- Biar console error / warnings rapi
      vim.g.vimtex_quickfix_mode = 0 -- 0 = no quickfix window otomatis
      vim.g.vimtex_fold_enabled = true -- enabling folding
      vim.g.vimtex_indent_enabled = true

      -- Conceal settings (hide some markup untuk tampilan lebih bersih)
      vim.opt.conceallevel = 2
      vim.g.tex_conceal = "abdmg" -- conceal accents, math, greek, dll

      -- Keymaps lokal untuk VimTeX (bisa lo sesuaikan leader)
      local map = vim.keymap.set
      -- compile
      map("n", "<leader>lc", "<cmd>VimtexCompile<CR>", { desc = "LaTeX: Compile" })
      -- view PDF
      map("n", "<leader>lv", "<cmd>VimtexView<CR>", { desc = "LaTeX: View PDF" })
      -- clean aux files
      map("n", "<leader>la", "<cmd>VimtexClean<CR>", { desc = "LaTeX: Clean auxiliary files" })
      -- stop compilation
      map("n", "<leader>lk", "<cmd>VimtexStop<CR>", { desc = "LaTeX: Stop compile" })
      -- toggle continuous compile
      map(
        "n",
        "<leader>lcw",
        "<cmd>VimtexCompile<CR><cmd>VimtexToggleContinuous<CR>",
        { desc = "LaTeX: Compile & toggle continuous" }
      )
    end,
  },
  {
    -- tambahan: autocomplete simbol latex
    "kdheepak/cmp-latex-symbols",
    ft = { "tex" },
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
      local cmp = require("cmp")
      cmp.setup.filetype("tex", {
        sources = cmp.config.sources({
          { name = "latex_symbols" },
          { name = "buffer" },
          -- lo bisa tambahin source lain
        }),
      })
    end,
  },
}
