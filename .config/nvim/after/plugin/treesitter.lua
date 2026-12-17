if NO_TREESITTER then return end

-- Install the configured parsers asynchronously; already-installed parsers are skipped.
require("nvim-treesitter").install({ "javascript", "typescript", "c", "lua", "rust", "systemverilog", "python", "vim", "vimdoc", "markdown", "markdown_inline" })

-- Start highlighting when a parser is available for the buffer's filetype.
vim.api.nvim_create_autocmd("FileType", { callback = function(args) pcall(vim.treesitter.start, args.buf) end })
