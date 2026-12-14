-- Elixir & Phoenix
-- Extra `lang.elixir` (lazyvim.json) sudah menyediakan: elixir-ls (LSP), treesitter elixir/heex/eex,
-- credo (kalau ada .credo.exs), neotest-elixir, dan keymap <leader>cp / <leader>cP (to/from pipe).
-- File ini menambahkan formatter `mix format` serta dukungan template Phoenix (HEEx).
return {
  -- Formatter: `mix format` membaca .formatter.exs proyek, termasuk plugin
  -- Phoenix.LiveView.HTMLFormatter untuk file .heex dan sigil ~H.
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        elixir = { "mix" },
        eelixir = { "mix" },
        heex = { "mix" },
        surface = { "mix" },
      },
      formatters = {
        -- Di Windows, `mix` adalah script .bat sehingga harus dipanggil dengan ekstensinya
        mix = vim.fn.has("win32") == 1 and { command = "mix.bat" } or nil,
      },
    },
  },

  -- Parser tambahan yang sering muncul di proyek Phoenix
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "elixir", "heex", "eex", "erlang", "css", "javascript" } },
  },

  -- Emmet di template HEEx/EEx (mis. ketik `div.card>p` lalu pilih dari completion)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        emmet_language_server = {
          filetypes = { "html", "heex", "eelixir", "css", "scss" },
        },
      },
    },
  },
}
