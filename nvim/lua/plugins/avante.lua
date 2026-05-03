return {
  {
    "yetone/avante.nvim",
    opts = {
      provider = "deepseek",
      auto_suggestions_provider = "deepseek",
      providers = {
        deepseek = {
          __inherited_from = "openai",
          endpoint = "https://api.deepseek.com",
          model = "deepseek-v4-flash",
          context_window = 64000,
          api_key_name = "DEEPSEEK_API_KEY",
          extra_request_body = {
            temperature = 0.6,
            max_tokens = 16384,
          },
        },
      },
    },
  },
}
