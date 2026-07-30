<!-- Header -->
<div align="center">
    <h1>Neovim Configuration</h1>
    <p>
        Focuses on intentionality and thoughtful design for an unparalleled experience
        <br />
        <a href="#features">Features</a>
        ·
        <a href="#installation">Installation</a>
        ·
        <a href="#keymaps">Keymaps</a>
    </p>
</div>

<!-- Demo -->
<div align="center">
    <img src="demo/demo.gif" alt="Neovim configuration demo" />
</div>

## About

This configuration embraces the philosophy that your editor should evolve with you. Every keymap and design choice prioritizes **intentionality** over convenience. The goal is to make navigation instinctive and editing flow naturally.

## Features

- **Batteries Included Language Support**
  - Language Server Protocol (LSP) support out of the box
  - In-line predictions and completion suggestions built-in
  - Common formatters, linters, and language parsers included

- **Simply Beautiful Aesthetic**
  - Features a nostalgic Gruvbox theme
  - Polished icons, borders, and colors that are easy on the eyes
  - Clean visual design that employs functional minimalism

- **Intuitive Window Management**
  - Keymaps for quick window navigation and creation
  - Support for managing help and quickfix windows
  - Robust mark support and reference

- **Thoughtful Modular Configuration**
  - Isolated plugin and keymap specifications with aggregators
  - Dedicated files for vim settings and utility functions
  - Consistent plugin file naming convention and sources in the README

- **Cohesive User Experience**
  - Git integration without leaving Neovim
  - Intuitive, semantic keymaps with intentionality in mind
  - Modern curated plugin collection

## Installation

### macOS

1. Install [Homebrew](https://brew.sh/)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

> [!IMPORTANT]
> Make sure to add Homebrew to your PATH when prompted by the installer.

2. Install Neovim and its dependencies

```bash
brew install neovim node go ripgrep fd lazygit make gnu-sed tree-sitter-cli
```

3. Install your favorite terminal emulator _(optional)_

I use Ghostty ([download](https://ghostty.org/download)) for Neovim.

> [!TIP]
> For the best experience, use a terminal that supports true color and ligatures.

4. Install a Nerd Font _(optional, but required for icons)_

You can find a list of Nerd Fonts [here](https://www.nerdfonts.com/font-downloads). I use [Maple Mono](https://github.com/subframe7536/maple-font). You should set the font in your terminal after.

5. Save your current Neovim configuration _(optional)_

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

6. Clone the repository

```bash
git clone https://github.com/rvaccone/neovim-config.git ~/.config/nvim
```

7. Remove the Supermaven plugin _(optional)_

```bash
rm ~/.config/nvim/lua/plugins/supermaven-inc/supermaven-nvim.lua
```

While I use [Supermaven](https://supermaven.com/)'s paid version, its free tier is excellent. You can remove the plugin to avoid activation prompts until you're ready to try it out for in-line prediction.

> [!IMPORTANT]
> Supermaven was sunset and is no longer available to new customers.

8. First launch

```
nvim
```

> [!NOTE]
> The first launch will automatically install all plugins, language servers, and formatters. This may take several minutes depending on your internet connection.

## Keymaps

Special Keys:

- `<leader>` → Spacebar
- `<cr>` → Enter/Return
- `<c-n>` → Control + n
- `<s-cr>` → Shift + Enter

> [!TIP]
> This configuration modifies some default Vim behaviors for better usability. See individual sections for details.

Modes:

- Normal: Default mode (press `Esc` to enter)
- Insert: Text editing mode (press `i` or `a` to enter)
- Visual: Selection mode (press `v` to enter)
- Command: Command mode (press `:` to enter)
- Terminal: Terminal mode (use the terminal keymaps)

> [!NOTE]
> Keymaps are organized by their location: `keymaps/` contains general keymaps, while `plugins/` paths indicate plugin-specific keymaps defined within the plugin specification file itself.

Quick links:

- [Help](#help)
- [Navigation](#navigation)
- [Bracket Navigation](#bracket-navigation)
- [Mark Management](#mark-management)
- [Window Management](#window-management)
- [Language Server Protocol (LSP)](#language-server-protocol-lsp)
- [Clipboard Operations](#clipboard-operations)
- [Text Manipulation](#text-manipulation)
- [Search and Replace](#search-and-replace)
- [Completion](#completion)
- [Language Tools](#language-tools)
- [Git](#git)
- [Quickfix](#quickfix)
- [System Tools](#system-tools)
- [Terminal](#terminal)

> [!TIP]
> Keymaps marked with 🔸 are recommended for new users to learn first.

### Help

| Keymap         | Action                                | Mode   | Source                   |
| -------------- | ------------------------------------- | ------ | ------------------------ |
| `<leader>ho`   | Focus help window or open help search | Normal | keymaps/help.lua         |
| `<leader>hq`   | Close help window                     | Normal | keymaps/help.lua         |
| `<leader>?` 🔸 | Show buffer keymaps                   | Normal | folke/which-key.nvim.lua |

### Navigation

| Keymap          | Action                                     | Mode           | Source                            |
| --------------- | ------------------------------------------ | -------------- | --------------------------------- |
| `j`             | Move down by visual line                   | Normal         | keymaps/navigation.lua            |
| `k`             | Move up by visual line                     | Normal         | keymaps/navigation.lua            |
| `f` / `t` 🔸    | Jump to a character ahead, colored by cost | Normal, Visual | rvaccone/quickdraw.nvim.lua       |
| `F` / `T`       | Jump to a character behind                 | Normal, Visual | rvaccone/quickdraw.nvim.lua       |
| `;` / `,`       | Repeat the last jump                       | Normal, Visual | rvaccone/quickdraw.nvim.lua       |
| `<cr>` 🔸       | Quick jump                                 | Normal         | nvim-mini/mini.jump2d.lua         |
| `<del>`         | Quick jump across windows                  | Normal         | nvim-mini/mini.jump2d.lua         |
| `<leader>ff` 🔸 | Find files                                 | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fg` 🔸 | Find with grep                             | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fs`    | Find in file                               | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fw`    | Find word                                  | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fb`    | Find buffer                                | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fd`    | Find diagnostics                           | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fm`    | Find marks                                 | Normal         | nvim-telescope/telescope.nvim.lua |
| `<leader>fr`    | Resume last find                           | Normal         | nvim-telescope/telescope.nvim.lua |

> [!NOTE]
> To ensure more intentional navigation, `<cr>` will allow you to jump to visible locations, replacing the default behavior. Similarly, `j` and `k` have been remapped to move by visual lines rather than file lines, making navigation more intuitive with wrapped text. The `f` and `t` motions reach any visible line: the view dims and every reachable character is colored by how many keystrokes it costs.

### Bracket Navigation

Using `lower-suffix` and `upper-suffix` (lower and upper case suffix) for a single target the following mappings are created:

- `[` + `upper-suffix` : go first
- `[` + `lower-suffix` : go backward
- `]` + `lower-suffix` : go forward
- `]` + `upper-suffix` : go last

Supported targets:

| Target                                            | Mappings            | Source                       |
| ------------------------------------------------- | ------------------- | ---------------------------- |
| Buffer                                            | `[B` `[b` `]b` `]B` | nvim-mini/mini.bracketed.lua |
| Comment block                                     | `[C` `[c` `]c` `]C` | nvim-mini/mini.bracketed.lua |
| Conflict marker                                   | `[X` `[x` `]x` `]X` | nvim-mini/mini.bracketed.lua |
| Diagnostic                                        | `[D` `[d` `]d` `]D` | nvim-mini/mini.bracketed.lua |
| File on disk                                      | `[F` `[f` `]f` `]F` | nvim-mini/mini.bracketed.lua |
| Git hunk                                          | `[H` `[h` `]h` `]H` | nvim-mini/mini.diff.lua      |
| Indent change                                     | `[I` `[i` `]i` `]I` | nvim-mini/mini.bracketed.lua |
| Jump from jumplist inside current buffer          | `[J` `[j` `]j` `]J` | nvim-mini/mini.bracketed.lua |
| Location from location list                       | `[L` `[l` `]l` `]L` | nvim-mini/mini.bracketed.lua |
| Old files                                         | `[O` `[o` `]o` `]O` | nvim-mini/mini.bracketed.lua |
| Quickfix entry from quickfix list                 | `[Q` `[q` `]q` `]Q` | nvim-mini/mini.bracketed.lua |
| Tree-sitter node and parents                      | `[T` `[t` `]t` `]T` | nvim-mini/mini.bracketed.lua |
| Undo states from specially tracked linear history | `[U` `[u` `]u` `]U` | nvim-mini/mini.bracketed.lua |
| Window in current tab                             | `[W` `[w` `]w` `]W` | nvim-mini/mini.bracketed.lua |
| Yank selection replacing latest put region        | `[Y` `[y` `]y` `]Y` | nvim-mini/mini.bracketed.lua |

### Mark Management

| Keymap         | Action            | Mode   | Source                   |
| -------------- | ----------------- | ------ | ------------------------ |
| `m:`           | Preview mark      | Normal | chentoast/marks.nvim.lua |
| `'` or `` ` `` | Show all marks    | Normal | folke/which-key.nvim.lua |
| `m1`-`9`       | Toggle bookmark   | Normal | chentoast/marks.nvim.lua |
| `dm1`-`9`      | Delete bookmark   | Normal | chentoast/marks.nvim.lua |
| `]1`-`9`       | Next bookmark     | Normal | chentoast/marks.nvim.lua |
| `[1`-`9`       | Previous bookmark | Normal | chentoast/marks.nvim.lua |

### Window Management

| Keymap             | Action                             | Mode           | Source                          |
| ------------------ | ---------------------------------- | -------------- | ------------------------------- |
| `<leader>0` 🔸     | Focus file tree                    | Normal         | nvim-neo-tree/neo-tree.nvim.lua |
| `<leader>nt`       | Toggle file tree                   | Normal         | nvim-neo-tree/neo-tree.nvim.lua |
| `<leader>-`        | Open file manager                  | Normal, Visual | stevearc/oil.nvim.lua           |
| `<leader>1`-`9` 🔸 | Focus or create window             | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>v1`-`9`   | Focus or create stacked window     | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>w1`-`9`   | Move the current window            | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>wx1`-`9`  | Swap the current window            | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>q1`-`9`   | Close window                       | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>z1`-`9`   | Save and close window              | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>wo`       | Close every other window           | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>wm`       | Toggle the zoom lens               | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>wu`/`wr`  | Undo/redo layout changes           | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>w=`       | Equalize window sizes              | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>w+`/`w-`  | Grow/shrink the current window     | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>b1`-`9`   | Return to breath (layout snapshot) | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>bb`       | Update the last visited breath     | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>bn`       | Hold a new breath                  | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>bd`       | Release the current breath         | Normal, Visual | rvaccone/wind.nvim.lua          |
| `<leader>bc`       | Clear all breaths                  | Normal, Visual | rvaccone/wind.nvim.lua          |
| `` <leader>b` ``   | Toggle current and previous layout | Normal, Visual | rvaccone/wind.nvim.lua          |
| `QQ`               | Close current window               | Normal, Visual | keymaps/quit.lua                |

> [!NOTE]
> You can also use the `q` key to close the floating parent directory.

### Language Server Protocol (LSP)

| Keymap         | Action                                         | Mode           | Source                       |
| -------------- | ---------------------------------------------- | -------------- | ---------------------------- |
| `gd` 🔸        | Go to definition                               | Normal         | keymaps/lsp.lua              |
| `<leader>gd`   | Go to definition in a new window               | Normal         | keymaps/lsp.lua              |
| `<leader>vgd`  | Go to definition in a new vertical window      | Normal         | keymaps/lsp.lua              |
| `gD`           | Go to declaration                              | Normal         | keymaps/lsp.lua              |
| `<leader>gD`   | Go to declaration in a new window              | Normal         | keymaps/lsp.lua              |
| `<leader>vgD`  | Go to declaration in a new vertical window     | Normal         | keymaps/lsp.lua              |
| `gi`           | Go to implementation                           | Normal         | keymaps/lsp.lua              |
| `gt`           | Go to type definition                          | Normal         | keymaps/lsp.lua              |
| `<leader>gt`   | Go to type definition in a new window          | Normal         | keymaps/lsp.lua              |
| `<leader>vgt`  | Go to type definition in a new vertical window | Normal         | keymaps/lsp.lua              |
| `gr`           | Show references                                | Normal         | keymaps/lsp.lua              |
| `K` 🔸         | Show documentation                             | Normal         | keymaps/lsp.lua              |
| `gs`           | Show signature help                            | Normal         | keymaps/lsp.lua              |
| `<leader>a` 🔸 | Code action                                    | Normal, Visual | keymaps/lsp.lua              |
| `<leader>rn`   | Rename symbol                                  | Normal         | keymaps/lsp.lua              |
| `<leader>lr`   | Restart LSP                                    | Normal         | keymaps/lsp.lua              |
| `<leader>dy`   | Yank diagnostic                                | Normal         | keymaps/diagnostics.lua      |
| `<leader>dh`   | Show & yank diagnostic hover                   | Normal         | keymaps/diagnostics.lua      |
| `]d`           | Next diagnostic                                | Normal         | nvim-mini/mini.bracketed.lua |
| `[d`           | Previous diagnostic                            | Normal         | nvim-mini/mini.bracketed.lua |

### Clipboard Operations

| Keymap          | Action                            | Mode           | Source                |
| --------------- | --------------------------------- | -------------- | --------------------- |
| `<leader>ya` 🔸 | Copy buffer and path to clipboard | Normal, Visual | keymaps/clipboard.lua |
| `yr`            | Replace word from clipboard       | Normal         | keymaps/clipboard.lua |
| `yR`            | Replace WORD from clipboard       | Normal         | keymaps/clipboard.lua |

### Text Manipulation

| Keymap       | Action                    | Mode           | Example                                       | Source                       |
| ------------ | ------------------------- | -------------- | --------------------------------------------- | ---------------------------- |
| `<leader>=`  | Evaluate and replace text | Normal         | Given `2+2`, `<leader>=iw` - Replace with `4` | nvim-mini/mini.operators.lua |
| `<leader>==` | Evaluate and replace line | Normal         | Given `2-2`, `<leader>==` - Replace with `0`  | nvim-mini/mini.operators.lua |
| `sa` 🔸      | Add surround              | Normal, Visual | `saiw"` - Surround word with quotes           | nvim-mini/mini.surround.lua  |
| `sd`         | Delete surround           | Normal         | `sd"` - Remove quotes                         | nvim-mini/mini.surround.lua  |
| `sr`         | Replace surround          | Normal         | `sr'"` - Change `'` to `"`                    | nvim-mini/mini.surround.lua  |
| `sf`         | Find surround (right)     | Normal         | `sf"` - Jump to next `"`                      | nvim-mini/mini.surround.lua  |
| `sF`         | Find surround (left)      | Normal         | `sF"` - Jump to previous `"`                  | nvim-mini/mini.surround.lua  |
| `sh`         | Highlight surround        | Normal         | `sh"` - Highlight quotes                      | nvim-mini/mini.surround.lua  |
| `sn`         | Update n_lines            | Normal         | `sn` - Update search lines                    | nvim-mini/mini.surround.lua  |

<details>
<Summary>Available Surroundings</Summary>

**Non-Language-Aware Surroundings:**

- `b` - Parentheses
- `f` - Function
- `q` - Quotes
- `t` - HTML/JSX/TSX tags
- `?` - User prompt

**Language-Aware Surroundings:**

| Key | Name                      | Languages                                                                     | Example Output                                                    |
| --- | ------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------- |
| `$` | Interpolation             | JS/TS: `${...}`, Lua: `$(...)`, Python: `{...}`, Shell: `${...}`              | `sa$` → `${`_selection_`}`                                        |
| `c` | Comment                   | JS/TS: `/*...*/`, JSX/TSX: `{/*...*/}`, Lua: `--[[...]]`, Python: `"""..."""` | `sac` → `/* `_selection_` */`                                     |
| `d` | Div                       | JSX/TSX: `<div className="">...</div>`, HTML: `<div>...</div>`                | `sad` → `<div className="">`_selection_`</div>`                   |
| `D` | View                      | JSX/TSX: `<View className="">...</View>`                                      | `saD` → `<View className="">`_selection_`</View>`                 |
| `l` | Log                       | JS/TS: `console.log(...)`, Lua/Python: `print(...)`                           | `sal` → `console.log(`_selection_`)`                              |
| `p` | Promise                   | JS/TS: `Promise<...>`, Python: `Awaitable[...]`                               | `sap` → `Promise<`_selection_`>`                                  |
| `t` | Custom Tag                | JSX/TSX/HTML                                                                  | `sat` → prompts for tag name → `<tag>`_selection_`</tag>`         |
| `T` | Custom Tag with className | JSX/TSX                                                                       | `saT` → prompts for tag → `<tag className="">`_selection_`</tag>` |
| `y` | Try-Catch                 | JS: `try {...} catch (error) {...}`, TS: typed catch, Lua: `pcall(...)`       | `say` → `try { `_selection_` } catch (error) {...}`               |

</details>

### Search and Replace

| Keymap       | Action                      | Mode           | Source                     |
| ------------ | --------------------------- | -------------- | -------------------------- |
| `<leader>sr` | Start search and replace    | Normal, Visual | keymaps/search.lua         |
| `<leader>sw` | Replace word under cursor   | Normal         | keymaps/search.lua         |
| `<leader>sn` | Clear search highlighting   | Normal         | keymaps/search.lua         |
| `<leader>sb` | Search document symbols     | Normal         | keymaps/lsp.lua            |
| `<leader>sB` | Search workspace symbols    | Normal         | keymaps/lsp.lua            |
| `<leader>sp` | Advanced search and replace | Normal         | nvim-pack/nvim-spectre.lua |

### Completion

| Keymap   | Action                    | Mode   | Source                             |
| -------- | ------------------------- | ------ | ---------------------------------- |
| `<c-n>`  | Next completion item      | Insert | saghen/blink.cmp.lua               |
| `<c-p>`  | Previous completion item  | Insert | saghen/blink.cmp.lua               |
| `<cr>`   | Accept completion         | Insert | saghen/blink.cmp.lua               |
| `<s-cr>` | Abort completion          | Insert | saghen/blink.cmp.lua               |
| `<tab>`  | Accept in-line prediction | Insert | supermaven-inc/supermaven-nvim.lua |

### Language Tools

| Keymap          | Action              | Mode   | Languages         | Source                                               |
| --------------- | ------------------- | ------ | ----------------- | ---------------------------------------------------- |
| `<leader>im`    | Add missing imports | Normal | TypeScript        | neovim/nvim-lspconfig.lua                            |
| `<leader>io` 🔸 | Organize imports    | Normal | TypeScript/Python | neovim/nvim-lspconfig.lua, stevearc/conform.nvim.lua |

### Git

| Keymap          | Action                          | Mode   | Source                     |
| --------------- | ------------------------------- | ------ | -------------------------- |
| `<leader>gb`    | Show git blame for line (float) | Normal | nvim-mini/mini.git.lua     |
| `<leader>ld` 🔸 | Open diff UI                    | Normal | sindrets/diffview.nvim.lua |
| `<leader>lb`    | Open diff UI for the branch     | Normal | sindrets/diffview.nvim.lua |
| `<leader>lh`    | Open file history UI            | Normal | sindrets/diffview.nvim.lua |
| `<leader>lq`    | Close diff UI                   | Normal | sindrets/diffview.nvim.lua |

### Quickfix

| Keymap       | Action         | Mode   | Source               |
| ------------ | -------------- | ------ | -------------------- |
| `<leader>co` | Open quickfix  | Normal | keymaps/quickfix.lua |
| `<leader>cq` | Close quickfix | Normal | keymaps/quickfix.lua |

### System Tools

| Keymap          | Action                            | Mode   | Source                    |
| --------------- | --------------------------------- | ------ | ------------------------- |
| `<leader>ln`    | Open plugin package manager       | Normal | aggregators/plugins.lua   |
| `<leader>lg` 🔸 | Open git UI                       | Normal | kdheepak/lazygit.nvim.lua |
| `<leader>lm`    | Open LSP and tool package manager | Normal | mason-org/mason.nvim.lua  |

### Terminal

| Keymap           | Action                                           | Mode     | Source                 |
| ---------------- | ------------------------------------------------ | -------- | ---------------------- |
| `<leader>t1`-`9` | Focus terminal, spawning it if it is missing     | Normal   | rvaccone/capo.nvim.lua |
| `<leader>tt` 🔸  | Reopen the last terminal or dismiss the visible  | Normal   | rvaccone/capo.nvim.lua |
| `<leader>tn`     | Spawn a terminal at the lowest free number       | Normal   | rvaccone/capo.nvim.lua |
| `<leader>td`     | Kill the current terminal; a busy one asks twice | Normal   | rvaccone/capo.nvim.lua |
| `<leader>tc`     | Forget every terminal and the stored roster      | Normal   | rvaccone/capo.nvim.lua |
| `<esc>` 🔸       | Dismiss an idle terminal; a busy one receives it | Terminal | rvaccone/capo.nvim.lua |

> [!NOTE]
> Hesitate after `<leader>t` and a card lists every terminal with what it is running and where. The roster persists per project, and a terminal that finishes a long job out of sight announces itself.

## Text Objects

| Shorthand | Text Object        | Source                |
| --------- | ------------------ | --------------------- |
| `a`       | Argument/parameter | nvim-mini/mini.ai.lua |
| `b`       | Bracket            | nvim-mini/mini.ai.lua |
| `f`       | Function           | nvim-mini/mini.ai.lua |
| `q`       | Scope              | nvim-mini/mini.ai.lua |
| `t`       | Tag                | nvim-mini/mini.ai.lua |
| `?`       | User prompt        | nvim-mini/mini.ai.lua |

Each text object can be used with `i` (inner) or `a` (around), combined with operators or visual mode. For example:

- `if` - Selects the contents of a function without the function name
- `ab` - Selects a pair of brackets and their content

You can also select the last and next instance with `l` and `n` respectively. For example:

- `ilf` - Selects the contents of the last function without the function name
- `anb` - Selects the next pair of brackets and their content

## Structure

```lua
📁 ~/.config/nvim
├── 📁 lua/
│   ├── 📁 aggregators/        # Loaders for modularity
│   │   ├── 📄 keymaps.lua     # Loads general keymap configurations
│   │   └── 📄 plugins.lua     # Loads all plugin configurations
│   ├── 📁 keymaps/            # General keybinding configurations
│   ├── 📁 plugins/            # Specific plugin configurations (with keymaps)
│   ├── 📄 autocmds.lua        # Autocommands
│   ├── 📄 ui.lua              # Overarching UI setup
│   └── 📄 vim_settings.lua    # Core Neovim settings
├── 📁 spell/                  # Spell checking files
├── 📄 .gitignore              # Git ignore rules
├── 📄 lazy-lock.json          # Plugin version lockfile
├── 📄 stylua.toml             # Lua formatter configuration file
└── 📄 init.lua                # Configuration entry point
```

### Plugin Naming Convention

Plugin configuration files under `lua/plugins` follow the format: `[GitHub username]/[repository].lua`
Example: `nvim-telescope/telescope.nvim.lua` for [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
