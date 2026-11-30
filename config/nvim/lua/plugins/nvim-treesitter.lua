return {
  "nvim-treesitter/nvim-treesitter",
  -- On Neovim 0.12+ (nightly/head), nvim-treesitter uses the 'main' branch rewrite.
  lazy = false,
  -- Parsers are compiled locally: skip the plugin unless the tree-sitter CLI
  -- and a C compiler are available (on Windows: start nvim from a VS Developer prompt).
  cond = function()
    if vim.fn.executable("tree-sitter") ~= 1 then
      return false
    end
    for _, cc in ipairs({ "cc", "gcc", "clang", "cl", "zig" }) do
      if vim.fn.executable(cc) == 1 then
        return true
      end
    end
    return false
  end,
  build = ":TSUpdate",
  opts = {
    ensure_installed = {
      "c",
      "cpp",
      "c_sharp",
      "lua",
      "vim",
      "vimdoc",
      "markdown",
      "markdown_inline",
      "make",
      "xml",
      "bash",
      "perl"
    },
  },
  config = function(_, opts)
    require("nvim-treesitter").setup(opts)
    if opts.ensure_installed then
      require("nvim-treesitter").install(opts.ensure_installed)
    end
  end,
}
