-- -------------- Vim global options --------------
-- More natural split locations
vim.o.splitbelow = true
vim.o.splitright = true

vim.o.ignorecase = true
vim.o.smartcase = true

-- This is redundant with the statusline which already shows mode
vim.o.showmode = false

-- Better color display, somehow?
vim.o.termguicolors = true

-- Highlight line of the cursor
vim.o.cursorline = true

-- Persistent undo
vim.o.undofile = true

-- Line number column
vim.o.number = true
vim.o.relativenumber = true

-- Color the column number 121 differently
vim.o.colorcolumn = "121"

-- Keep signcolumn on by default
vim.wo.signcolumn = "yes"

-- Keep 5 lines above and below cursor to keep it centered vertically
vim.o.scrolloff = 5

-- Decrease updatetime (default 4000)
vim.o.updatetime = 250

-- Control ex-mode tab-completion — this should feel natural
-- See :h wildmode for more details
vim.o.wildmode = "longest:full,full"
-- Ignore case when tab-completing files and directories in ex-mode
vim.o.wildignorecase = true

-- How to deal with and display tab/space characters
vim.o.list = true
vim.o.listchars = "tab:▷⋅,trail:⋅,nbsp:⋅"

-- When pressing `*` to search for word under cursor, consider that `-` is part of a word.
vim.opt_local.iskeyword:append("-")

-- Set terminal title, from https://www.reddit.com/r/neovim/comments/17uez05/set_powershellwindows_terminal_tab_title/
vim.opt.title = true
vim.opt.titlestring = [[%t – %{fnamemodify(getcwd(), ':t')}]]

-- File indentation
vim.api.nvim_create_autocmd("FileType", {
  pattern = "json",
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 2
    vim.bo.expandtab = true
  end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.geojson",
  callback = function()
    vim.bo.filetype = "json"
  end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.rpic",
  callback = function()
    vim.bo.filetype = "json"
  end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.vrt",
  callback = function()
    vim.bo.filetype = "xml"
  end,
})

-- -------------- Mappings --------------
--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Override vim-gh-line default keymap
vim.g.gh_line_map = "<leader>og"
vim.g.gh_line_blame_map_default = 0
vim.g.gh_open_command = 'fn() { echo "$@" | tr -d "\n" | wl-copy && notify-send "Copied \'$@\' to clipboard"; }; fn '
-- A gh_repo_map_default variable is missing:
-- https://github.com/ruanyl/vim-gh-line/blob/fbf368bdfad7e5478009a6dc62559e6b2c72d603/plugin/vim-gh-line.vim#L37-L39
vim.g.gh_repo_map = "_"

-- Remove zoomwintab default keymaps
vim.g.zoomwintab_remap = 0
vim.g.zoomwintab_hidetabbar = 0

-- Disable Neovim Python provider which bloats startuptime when in a "heavy" Python virtualenv
-- (taken from `:h python-provider`)
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0

-- Taken from https://bryankegley.me/posts/nvim-getting-started/
local key_mapper = function(mode, key, result)
  vim.api.nvim_set_keymap(mode, key, result, { noremap = true, silent = true })
end

-- Close the current buffer and move to the previous one
-- (depends on the moll/vim-bbye plugin)
key_mapper("n", "<leader>x", ":Bdelete<CR>")

-- Zoom/unzoom the current window
key_mapper("n", "<leader>z", ":ZoomWinTabToggle<CR>")

-- Mappings to yank to system clipboard
key_mapper("n", "<leader>y", '"+y')
key_mapper("n", "<leader>yA", 'magg"+yG`a') -- "yank all"
key_mapper("v", "<leader>y", '"+y')
key_mapper("n", "<leader>Y", '"+y$')
key_mapper("v", "<leader>Y", '"+y$')

-- preserve indentation while pasting text from the clipboard
key_mapper("n", "<leader>p", ":set paste<CR>:put  +<CR>:set nopaste<CR>")
key_mapper("n", "<leader>P", ":set paste<CR>:put!  +<CR>:set nopaste<CR>")

-- Toggle nvim-tree file explorer
key_mapper("n", "<leader>tt", ":NvimTreeToggle<CR>")

-- Telescope mappings
key_mapper("n", "<leader>e", ":Telescope find_files<CR>") -- "edit"
key_mapper("n", "<leader>of", ":Telescope oldfiles<CR>") -- "oldfiles"
key_mapper("n", "<leader>/", ":Telescope current_buffer_fuzzy_find<CR>") -- "search"
key_mapper("n", "<leader>g", ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>") -- "grep"
key_mapper("n", "<leader>wg", ":Telescope grep_string<CR>") -- "word grep"
key_mapper("n", "<leader>tr", ":Telescope resume<CR>")
key_mapper("n", "<leader>tb", ":Telescope buffers<CR>")

key_mapper("i", "<S-Tab>", "<C-D>") -- make shift-tab work as expected in insert mode (https://stackoverflow.com/a/4766304/9977650)

-- Trouble (diagnostics window) mappings
-- key_mapper("n", "<leader>dl", "<cmd>TroubleToggle<cr>")
-- key_mapper("n", "<leader>dw", "<cmd>TroubleToggle workspace_diagnostics<cr>")
-- key_mapper("n", "<leader>dl", "<cmd>TroubleToggle loclist<cr>")
-- key_mapper("n", "<leader>dq", "<cmd>TroubleToggle quickfix<cr>")
-- key_mapper("n", "gr", "<cmd>TroubleToggle lsp_references<cr>")
vim.keymap.set("n", "<leader>q", function()
  vim.diagnostic.open_float({ source = true })
end, { noremap = true, silent = true, desc = "Open floating diagnostic message" })

-- smart-splits mappings
vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)

-- conform mappings
vim.keymap.set({ "n", "v" }, "<leader>b", function()
  require("conform").format({
    async = true,
    bufnr = bufnr,
  })
end, { buffer = bufnr, desc = "[B]eautify (format) current buffer", noremap = true })

require("colorscheme")

-- [[ Highlight on yank ]]
-- See `:help vim.highlight.on_yank()`
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ timeout = 300 })
  end,
  group = highlight_group,
  pattern = "*",
})

-- Ignore quickfix list in buffer list (is ignored by [b mappings]
-- Taken from https://github.com/tpope/vim-unimpaired/issues/68#issuecomment-42195349
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function()
    vim.opt_local.buflisted = false
  end,
})

-- Map vim filetypes for esoteric filetypes
vim.filetype.add({
  extension = {
    geojson = "json",
    vrt = "xml",
  },
  pattern = {
    [".*%.nomad%.tpl"] = "hcl",
  },
})

-- Restore cursor position
-- Taken from https://stackoverflow.com/a/72939989/9977650
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
  pattern = { "*" },
  callback = function()
    vim.api.nvim_exec('silent! normal! g`"zv', false)
  end,
})

-- Open NvimTree at startup on directory
-- Taken from https://github.com/nvim-tree/nvim-tree.lua/wiki/Open-At-Startup
local function open_nvim_tree(data)
  -- buffer is a directory
  local directory = vim.fn.isdirectory(data.file) == 1

  if not directory then
    return
  end

  -- change to the directory
  if directory then
    vim.cmd.cd(data.file)
  end

  -- open the tree
  require("nvim-tree.api").tree.open()
end
vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })

local actions = require("telescope.actions")
require("telescope").setup({
  defaults = {
    mappings = {
      i = {
        ["<esc>"] = "close",
        ["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
        ["<C-f>"] = actions.to_fuzzy_refine,
        ["<C-Down>"] = actions.cycle_history_next,
        ["<C-Up>"] = actions.cycle_history_prev,
      },
    },
  },
  extensions = {
    live_grep_args = {
      auto_quoting = true,
      mappings = {
        i = {
          ["<C-k>"] = require("telescope-live-grep-args.actions").quote_prompt({ postfix = " -g'!tests/' " }),
        },
      },
    },
  },
})

-- Enable telescope fzf native, if installed
require("telescope").load_extension("fzf")

-- Enables to add ripgrep options such as `-g` to the "Live Grep" Telescope finder
require("telescope").load_extension("live_grep_args")

-- [[ Configure Treesitter ]]
-- See `:help nvim-treesitter`
require("nvim-treesitter").setup({
  highlight = { enable = true },
  indent = { enable = true, disable = { "python" } },
})

-- Enable treesitter syntax highlighting for all supported languages
vim.api.nvim_create_autocmd('FileType', {
  callback = function(event)
    if vim.treesitter.language.add(event.match) then
      vim.treesitter.start()
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

vim.keymap.set({ "x", "o" }, "af", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
end, { desc = "Select around function" })
vim.keymap.set({ "x", "o" }, "if", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
end, { desc = "Select inner function" })
vim.keymap.set({ "x", "o" }, "ac", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
end, { desc = "Select around class" })
vim.keymap.set({ "x", "o" }, "ic", function()
  require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
end, { desc = "Select inner class" })

require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
  },
})

require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
    astro = { "deno_fmt" },
    javascript = { "prettier" },
    json = { "jq" },
    html = { "prettier" },
    sql = { "sqlfluff" },
    hcl = { "hcl" },
    nix = { "alejandra" },
  },
})

-- See `:help vim.diagnostic.*` for documentation on any of the below functions
local opts = { noremap = true, silent = true }
vim.keymap.set(
  "n",
  "[d",
  vim.diagnostic.goto_prev,
  { noremap = true, silent = true, desc = "Go to previous diagnostic message" }
)
vim.keymap.set(
  "n",
  "]d",
  vim.diagnostic.goto_next,
  { noremap = true, silent = true, desc = "Go to next diagnostic message" }
)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc, mode)
      mode = mode or "n"
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    map("grn", vim.lsp.buf.rename, "ReName")
    map("gra", vim.lsp.buf.code_action, "Execute Code Action", { "n", "x" })

    -- Goto definition, redirecting Cython stubs (.pyi) to their sibling implementation (.pyx), which LSPs can't resolve
    map("<leader>d", function()
      local name = vim.fn.expand("<cword>")
      vim.lsp.buf.definition({
        on_list = function(list)
          local items = {}
          for _, item in ipairs(list.items) do
            local pyx = item.filename:gsub("%.pyi$", ".pyx")
            if pyx ~= item.filename and vim.uv.fs_stat(pyx) then
              for lnum, line in ipairs(vim.fn.readfile(pyx)) do
                if
                  line:match("^%s*def%s+" .. name .. "%f[%W]")
                  or line:match("^%s*c?p?def%s+.-%f[%w_]" .. name .. "%s*%(")
                  or line:match("^%s*class%s+" .. name .. "%f[%W]")
                then
                  item = { filename = pyx, lnum = lnum, col = 1, text = line }
                  break
                end
              end
            end
            table.insert(items, item)
          end

          if #items == 1 then
            vim.cmd("edit " .. vim.fn.fnameescape(items[1].filename))
            vim.api.nvim_win_set_cursor(0, { items[1].lnum, math.max(items[1].col - 1, 0) })
          else
            require("telescope.pickers")
              .new({}, {
                prompt_title = "LSP Definitions",
                finder = require("telescope.finders").new_table({
                  results = items,
                  entry_maker = require("telescope.make_entry").gen_from_quickfix({}),
                }),
                previewer = require("telescope.config").values.qflist_previewer({}),
                sorter = require("telescope.config").values.generic_sorter({}),
              })
              :find()
          end
        end,
      })
    end, "Goto Definition (.pyi -> .pyx)")
    map("<leader>r", require("telescope.builtin").lsp_references, "Goto Reference(s)")
    map("<leader>i", require("telescope.builtin").lsp_incoming_calls, "Incoming calls")
    map("<leader>s", "<cmd>AerialToggle!<CR>", "Open Aerial symbols outline")

    map("K", vim.lsp.buf.hover, "Hover documentation")

    map("<leader>ws", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Workspace Symbols")
    map("<leader>wa", vim.lsp.buf.add_workspace_folder, "Workspace Add folder")
    map("<leader>wr", vim.lsp.buf.remove_workspace_folder, "Workspace Remove folder")
    map("<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "Workspace List folders")

    -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
    ---@param client vim.lsp.Client
    ---@param method vim.lsp.protocol.Method
    ---@param bufnr? integer some lsp support methods only in specific files
    ---@return boolean
    local function client_supports_method(client, method, bufnr)
      if vim.fn.has("nvim-0.11") == 1 then
        return client:supports_method(method, bufnr)
      else
        return client.supports_method(method, { bufnr = bufnr })
      end
    end

    -- The following two autocommands are used to highlight references of the
    -- word under your cursor when your cursor rests there for a little while.
    --    See `:help CursorHold` for information about when this is executed
    --
    -- When you move your cursor, the highlights will be cleared (the second autocommand).
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if
      client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf)
    then
      local highlight_augroup = vim.api.nvim_create_augroup("kickstart-lsp-highlight", { clear = false })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd("LspDetach", {
        group = vim.api.nvim_create_augroup("kickstart-lsp-detach", { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({ group = "kickstart-lsp-highlight", buffer = event2.buf })
        end,
      })
    end

    -- The following code creates a keymap to toggle inlay hints in your
    -- code, if the language server you are using supports them
    --
    -- This may be unwanted, since they displace some of your code
    if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
      map("<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
      end, "[T]oggle Inlay [H]ints")
    end
  end,
})

vim.lsp.enable("ty")
vim.lsp.enable("ruff")
vim.lsp.enable("bashls")
vim.lsp.enable("docker_language_server")
vim.lsp.enable("jsonls")
vim.lsp.enable("ts_ls")

vim.diagnostic.config({
  virtual_text = false,
})

local cmp = require("cmp")
local luasnip = require("luasnip")
cmp.setup({
  -- Somehow a snippet plugin is mandatory, even if not used?
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    -- ['<C-Space>'] = cmp.mapping.complete {},   -- Don't know what this does
    ["<CR>"] = cmp.mapping.confirm({ select = false }), -- `select = true`: Accept currently selected item / `select = false`: Only confirm explicitly selected items
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<C-y>"] = require("minuet").make_cmp_map(), -- trigger manual minuet-ai completion
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "path" },
    {
      name = "buffer",
      keyword_length = 3,
      option = {
        -- Complete using all visible buffers, taken from
        -- https://github.com/hrsh7th/cmp-buffer#visible-buffers
        get_bufnrs = function()
          local bufs = {}
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            bufs[vim.api.nvim_win_get_buf(win)] = true
          end
          return vim.tbl_keys(bufs)
        end,
      },
    },
    -- { name = "minuet" },
  },
  performance = {
    fetching_timeout = 2000, -- For Minuet LLM completion that can be slow
  },
  formatting = {
    format = function(entry, vim_item)
      vim_item.menu = ({
        nvim_lsp = "[LSP]",
        path = "[Path]",
        buffer = "[Buffer]",
      })[entry.source.name]
      return vim_item
    end,
  },
})

require("gitsigns").setup()

require("Comment").setup()

require("auto-save").setup()

require("nvim-tree").setup({
  sync_root_with_cwd = true,
  filters = {
    custom = { "^.git$" },
  },
})

require("colorizer").setup()

require("flash").setup({
  -- Deactivate the label for the first match (you can jump to it with `<CR>`)
  label = {
    current = false,
  },
  search = {
    -- Entering a label is triggered only when typing `:` first, to prevent jumping to random labels
    -- when searching for a word that doesn't exist.
    -- trigger = ":",
  },
  modes = {
    -- clever-f is better in my opinion than flash for smart f, F, t, T
    char = {
      enabled = false,
    },
  },
})
vim.api.nvim_set_hl(0, "FlashLabel", { link = "IncSearch", bold = true })
vim.keymap.set({ "n", "x", "o" }, "S", function()
  require("flash").treesitter()
end, { noremap = true, silent = true, desc = "Flash Treesitter" })
vim.keymap.set("o", "r", function()
  require("flash").remote()
end, { noremap = true, silent = true, desc = "Flash remote" })

require("aerial").setup({})

require("lualine").setup({
  sections = {
    -- Show only first line of mode in status line
    lualine_a = {
      {
        "mode",
        fmt = function(str)
          return str:sub(1, 1)
        end,
      },
    },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = { "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  options = {
    disabled_filetypes = {
      statusline = { "NvimTree" },
    },
  },
})

require("bufferline").setup({
  options = {
    offsets = {
      { filetype = "NvimTree" },
    },
  },
})

-- This is indent-blankline
require("ibl").setup()

require("which-key").setup()

require("trouble").setup({ mode = "document_diagnostics" })

require("nvim-navbuddy").setup({ lsp = { auto_attach = true } })

function hasApiKey()
  local apiKey = os.getenv("CODESTRAL_API_KEY")
  return apiKey ~= nil and apiKey ~= ""
end

if hasApiKey() then
  require("minuet").setup({
    provider = "codestral",
    context_window = 8192,
    throttle = 250, -- only send the request every x milliseconds
    provider_options = {
      codestral = {
        model = "codestral-latest",
        end_point = "https://codestral.mistral.ai/v1/fim/completions",
        api_key = "CODESTRAL_API_KEY",
        stream = true,
        optional = {
          max_tokens = 64,
          stop = { "\n\n" },
        },
      },
    },
  })
end
