# nvim

Personal Neovim config built on [lazy.nvim](https://github.com/folke/lazy.nvim)

## Structure

```
init.lua                -- Entry point: Loader + bootstraps lazy
lua/config/
  options.lua           -- Editor options
  keymap.lua            -- Keymap
  lazy.lua              -- lazy.nvim bootstrap + setup
lua/plugins/
  *.lua                 -- Plugins
```

## Plugins

| Plugin                                                                      | Purpose                                                                                                 |
| --------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| [snacks.nvim](https://github.com/folke/snacks.nvim)                         | Collection of plugins: Picker/fuzzy finder, file explorer, dashboard, git integration, notifications... |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)                  | LSP client configuration                                                                                |
| [blink.cmp](https://github.com/saghen/blink.cmp)                            | Code Completions                                                                                        |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim)                       | Lua LSP support for the Neovim API                                                                      |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)       | Syntax highlighting, indentation                                                                        |
| [conform.nvim](https://github.com/stevearc/conform.nvim)                    | Formatting on save                                                                                      |
| [nvim-lint](https://github.com/mfussenegger/nvim-lint)                      | Linting on save                                                                                         |
| [nvim-java](https://github.com/nvim-java/nvim-java)                         | Java LSP setup                                                                                          |
| [easy-dotnet.nvim](https://github.com/GustavEikaas/easy-dotnet.nvim)        | C#/.NET: Roslyn LSP, build, run, test and debug                                                         |
| [xcodebuild.nvim](https://github.com/wojciech-kulik/xcodebuild.nvim)        | Build, run, test and debug Xcode projects                                                               |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap)                        | Debugger (lldb for C/Swift)                                                                             |
| [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)                      | Debugger UI                                                                                             |
| [nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text) | Inline variable values while debugging                                                                  |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs)                  | Auto-close brackets/quotes                                                                              |
| [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)                | Auto-close/rename HTML/JSX tags                                                                         |
| [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim)               | Floating terminal                                                                                       |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)                | Statusline                                                                                              |
| [noice.nvim](https://github.com/folke/noice.nvim)                           | UI for cmdline/messages                                                                                 |
| [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim)    | Live markdown preview in browser                                                                        |
| [live-server.nvim](https://github.com/barrettruth/live-server.nvim)         | Live-reloading local dev server                                                                         |
| [claude-code.nvim](https://github.com/greggh/claude-code.nvim)              | Claude Code in a split                                                                                  |
| [rose-pine](https://github.com/rose-pine/neovim)                            | Rose Pine Colorscheme                                                                                   |

## Setup

Needs macOS with [Homebrew](https://brew.sh) and Xcode (App Store). On a new machine run:

```zsh
brew install neovim git node ripgrep fd lazygit gh tree-sitter-cli \
  lua-language-server vscode-langservers-extracted marksman stylua clang-format prettier eslint \
  maven xcode-build-server xcbeautify xcp
brew install --cask dotnet-sdk claude-code font-meslo-lg-nerd-font

npm install -g @typescript/native-preview
dotnet tool install -g EasyDotnet

git clone https://github.com/Moritz2k1/nvim.git ~/.config/nvim
nvim
```

| Package                        | Used for                                   |
| ------------------------------ | ------------------------------------------ |
| ripgrep, fd                    | File/text search                           |
| lazygit, gh                    | Git UI, GitHub integration                 |
| tree-sitter-cli                | Compiling treesitter parsers               |
| lua-language-server            | Lua LSP                                    |
| vscode-langservers-extracted   | HTML/CSS/JSON LSPs                         |
| marksman                       | Markdown LSP                               |
| @typescript/native-preview     | `tsgo`, TS7 native TypeScript LSP          |
| stylua, clang-format, prettier | Formatters (Lua, C, web/Markdown/JSON)     |
| eslint                         | JS/TS linter                               |
| maven                          | Java build (nvim-java installs jdtls)      |
| xcode-build-server             | Makes sourcekit-lsp work in Xcode projects |
| xcbeautify                     | Readable Xcode build logs                  |
| xcp                            | Keeps the .xcodeproj in sync with files    |
| dotnet-sdk, EasyDotnet         | C#/.NET (Roslyn LSP gets installed by it)  |
| claude-code                    | `claude` CLI for claude-code.nvim          |

Swift, clangd, lldb and xmllint come with Xcode.

Per project:

- Xcode project: run `:XcodebuildSetup` once.
- EF Core migrations: `dotnet tool install -g dotnet-ef`.
