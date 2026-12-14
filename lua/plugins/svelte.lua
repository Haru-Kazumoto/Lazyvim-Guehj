-- Svelte & SvelteKit
-- Extra `lang.svelte` (lazyvim.json) sudah menyediakan: svelte-language-server (LSP),
-- treesitter svelte, typescript-svelte-plugin untuk vtsls (import .svelte dari file .ts/.js),
-- dan prettier sebagai formatter (butuh `prettier-plugin-svelte` di devDependencies proyek;
-- template SvelteKit dari `npx sv create` sudah menyertakannya).
-- Tailwind & ESLint sudah aktif lewat extras lang.tailwind dan linting.eslint (keduanya mendukung .svelte).
-- File ini menambahkan beberapa hal yang belum ada di extra tersebut.
return {
  -- Svelte LSP tidak otomatis tahu kalau file .ts/.js berubah (mis. +page.ts, lib/*.ts),
  -- sehingga tipe di komponen .svelte bisa basi. Beritahu server tiap kali file JS/TS disimpan.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        svelte = {
          on_attach = function(client)
            vim.api.nvim_create_autocmd("BufWritePost", {
              group = vim.api.nvim_create_augroup("svelte_ts_js_change_" .. client.id, { clear = true }),
              pattern = { "*.js", "*.ts", "*.mjs", "*.cjs", "*.mts", "*.cts" },
              callback = function(ctx)
                client:notify("$/onDidChangeTsOrJsFile", { uri = vim.uri_from_fname(ctx.match) })
              end,
            })
          end,
        },
      },
    },
  },

  -- Emmet di komponen Svelte (ditambahkan ke filetypes yang sudah diset di elixir.lua)
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local emmet = opts.servers.emmet_language_server
      if emmet then
        emmet.filetypes = emmet.filetypes or { "html", "css", "scss" }
        if not vim.tbl_contains(emmet.filetypes, "svelte") then
          table.insert(emmet.filetypes, "svelte")
        end
      end
    end,
  },

  -- Parser tambahan yang sering muncul di proyek SvelteKit
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "svelte", "typescript", "javascript", "css", "scss", "html" } },
  },

  -- Unit test dengan Vitest (default di SvelteKit) lewat neotest (extra test.core)
  {
    "nvim-neotest/neotest",
    dependencies = { "marilari88/neotest-vitest" },
    opts = { adapters = { ["neotest-vitest"] = {} } },
  },
}
