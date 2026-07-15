return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            -- Allow clangd to query the MinGW-w64 gcc/clang on PATH so it
            -- picks up the real system include paths (stdio.h, etc.)
            -- instead of the bundled clangd's default MSVC-style target.
            "--query-driver=C:/mingw64/bin/*.exe",
          },
        },
      },
    },
  },
}
