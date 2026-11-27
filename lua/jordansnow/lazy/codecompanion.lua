return {
  "olimorris/codecompanion.nvim",
  config = function()
    require("codecompanion").setup({
      interactions = {
        chat = {
          adapter = "codex",
        },
      },
      adapters = {
        acp = {
          codex = function()
            return require("codecompanion.adapters").extend("codex", {
              defaults = {
                auth_method = "chat-gpt",
              },
            })
          end,
        },
      },
    })
  end
}
