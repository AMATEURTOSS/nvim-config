return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        always_show_bufferline = false, -- 버퍼가 2개 이상일 때만 표시
        diagnostics = "nvim_lsp",
        separator_style = "thin",
        offsets = {
          { filetype = "neo-tree", text = "Files", highlight = "Directory", separator = true },
        },
      },
    })

    vim.keymap.set("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "버퍼 닫기" })
    vim.keymap.set("n", "<leader>bo", function() Snacks.bufdelete.other() end, { desc = "다른 버퍼 모두 닫기" })
    vim.keymap.set("n", "<leader>bp", "<cmd>BufferLinePick<CR>", { desc = "버퍼 골라서 이동" })
    vim.keymap.set("n", "<leader>b<", "<cmd>BufferLineMovePrev<CR>", { desc = "버퍼 왼쪽으로 이동" })
    vim.keymap.set("n", "<leader>b>", "<cmd>BufferLineMoveNext<CR>", { desc = "버퍼 오른쪽으로 이동" })
  end,
}
