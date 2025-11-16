return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = {
    { "zbirenbaum/copilot.lua" }, -- garante que o Copilot está carregado
    { "nvim-lua/plenary.nvim" },
  },
  build = "make tiktoken",
  opts = {
    window = {
      layout = "float",
      relative = "editor",
      border = "rounded",
      width = 0.8,
      height = 0.8,
    },
  },
  keys = {
    {
      "<leader>cc",
      function()
        require("CopilotChat").toggle()
      end,
      desc = "Copilot Chat",
    },
    {
      "<leader>ce",
      function()
        require("CopilotChat").explain()
      end,
      desc = "Explicar código",
    },
    {
      "<leader>cf",
      function()
        require("CopilotChat").fix()
      end,
      desc = "Sugerir correção",
    },
    {
      "<leader>ct",
      function()
        require("CopilotChat").tests()
      end,
      desc = "Gerar testes",
    },
  },
}
