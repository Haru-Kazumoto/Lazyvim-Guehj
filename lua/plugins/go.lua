-- Go
-- Extra `lang.go` (lazyvim.json) sudah menyediakan: gopls (LSP, dengan inlay hints & codelens),
-- treesitter go/gomod/gowork/gosum, formatter goimports + gofumpt (via conform),
-- gomodifytags & impl (code action), delve + nvim-dap-go (debug, butuh extra dap.core),
-- dan neotest-golang (test, butuh extra test.core). Tool-tool tersebut dipasang otomatis oleh Mason.
-- File ini menambahkan linter golangci-lint dan parser untuk template Go.
return {
  -- Pastikan golangci-lint ikut dipasang oleh Mason
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "golangci-lint" } },
  },

  -- Linting dengan golangci-lint (membaca .golangci.yml proyek bila ada)
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        go = { "golangcilint" },
      },
    },
  },

  -- Parser tambahan: template Go (html/template, text/template) dan komentar
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "go", "gomod", "gowork", "gosum", "gotmpl", "comment" } },
  },
}
