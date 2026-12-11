# Neovim config

Personal Neovim settings based on [Kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).
The plugin lockfile records the installed plugin revisions.

## Reset and install on macOS or Linux

Download and run the installer:

```sh
curl -fsSLo neovim-install.sh https://raw.githubusercontent.com/choicespecs/neovim-config/main/install.sh
bash neovim-install.sh
nvim
```

The installer clones the latest config before moving any existing config into a
backup directory beside it. It prints the backup path and preserves Neovim's
plugin data, cache, and undo history. On macOS, it uses Homebrew if available
to install missing command-line tools. On Linux, install missing tools with
your package manager first.

## Manual installation


Use Neovim 0.12 or newer. Install Git, ripgrep, fd, the Tree-sitter CLI,
Node.js with npm, curl, unzip, make, and a C compiler. LazyGit is optional.
On macOS with Homebrew and the Xcode Command Line Tools, you can install
the additional tools with:

```sh
brew install neovim ripgrep fd tree-sitter-cli node lazygit
```

On macOS or Linux, clone the repository and start Neovim:

```sh
git clone https://github.com/choicespecs/neovim-config.git "${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
nvim
```

Move an existing Neovim configuration aside before cloning. On Windows,
use the configuration directory reported by `:echo stdpath('config')`.
On first launch, Neovim installs the plugins and Mason installs the Lua,
Python, and TypeScript language servers plus StyLua. Run `:Mason` to check
installation progress.

## Sync settings

Run `git pull` in the configuration directory to fetch changes. Run
`:lua vim.pack.update(nil, { target = 'lockfile' })` inside Neovim to sync
installed plugins to the revisions in the updated lockfile, then restart Neovim.

## Shortcuts

Both Leader and Local Leader are **Space**. Keys separated by spaces are
pressed in sequence, so `Space s f` means press Space, then `s`, then `f`.
`Ctrl+h` means hold Ctrl while pressing `h`. Uppercase letters are intentional.
Shortcuts use Normal mode unless another mode is listed.

Press `Space` and pause to see available leader shortcuts in WhichKey.
Use `Space s k` to search keymaps. For standard Neovim commands, see
`:help quickref`.

### Windows, files, and editing

| Keys | Action |
| --- | --- |
| `Ctrl+h` / `Ctrl+l` | Focus the window to the left or right |
| `Ctrl+j` / `Ctrl+k` | Focus the window below or above |
| `Space Tab` | Switch to the previously focused window |
| `Esc` | Clear search highlighting |
| `Esc Esc` | Leave Terminal mode |
| `Space e` | Toggle the Neo-tree file explorer |
| `\` | Reveal the current file in Neo-tree. In the filesystem tree, close the explorer |
| `Space f` | Format with Conform in Normal or Visual mode |
| `Space q` | Open the diagnostics location list |
| `[d` / `]d` | Jump to the previous or next diagnostic and show its details |
| `Space m p` | Start or stop the browser preview in a Markdown buffer |

From your project root, run `nvim` and press `Space e` to open Neo-tree.
Press `Enter` on a file to open it and use `Space Tab` to switch between
the sidebar and the editing window. Run `nvim .` to open Neo-tree at startup.

In Neo-tree, press `?` for the full list of shortcuts for the current view.
Common keys are `Enter` to open, `Space` to expand or collapse a node,
`s` or `S` to open in a vertical or horizontal split, `t` to open in a tab,
`a` to create a file, `A` to create a directory, `r` to rename, and `q` to close.

### Search with Telescope

| Keys | Action |
| --- | --- |
| `Space s f` | Find files |
| `Space s g` | Search project text with live grep |
| `Space s w` | Search for the word under the cursor or the Visual selection |
| `Space s /` | Search text across open files |
| `Space /` | Fuzzy search within the current buffer |
| `Space Space` | Find open buffers |
| `Space s .` | Find recent files |
| `Space s r` | Resume the previous Telescope picker |
| `Space s s` | Browse Telescope pickers |
| `Space s h` | Search help tags |
| `Space s k` | Search keymaps |
| `Space s c` | Search commands |
| `Space s d` | Browse diagnostics |
| `Space s n` | Find files in the Neovim config directory |

Inside a Telescope picker, use `Enter` to open the selected result and
`Ctrl+n` / `Ctrl+p` to move through results in Insert mode. Press `Ctrl+/`
in Insert mode or `?` in Normal mode to see all keys for that picker.

### Language server (LSP)

These shortcuts apply when a language server is attached. Actions depend on
what the server supports.

| Keys | Action |
| --- | --- |
| `grd` | Go to definition with Telescope |
| `grD` | Go to declaration |
| `grr` | Find references with Telescope |
| `gri` | Find implementations with Telescope |
| `grt` | Find type definitions with Telescope |
| `gO` | Browse document symbols with Telescope |
| `gW` | Search workspace symbols with Telescope |
| `grn` | Rename the symbol under the cursor |
| `gra` | Show code actions in Normal or Visual mode |
| `Space t h` | Toggle inlay hints when supported |
| `K` | Show hover documentation (Neovim default) |
| `grx` | Run a code lens (Neovim default) |
| `Ctrl+s` | Show signature help in Insert mode (Neovim default) |

### Completion and snippets

These are the Blink Insert-mode shortcuts.

| Keys | Action |
| --- | --- |
| `Ctrl+Space` | Open completion or toggle documentation for the selected entry |
| `Ctrl+n` / `Down` | Select the next suggestion |
| `Ctrl+p` / `Up` | Select the previous suggestion |
| `Ctrl+y` | Accept the selected suggestion |
| `Ctrl+e` | Cancel completion |
| `Ctrl+b` / `Ctrl+f` | Scroll completion documentation up or down |
| `Tab` / `Shift+Tab` | Jump to the next or previous snippet placeholder |
| `Ctrl+k` | Toggle signature help |

Blink also provides these Command-line mode shortcuts.

| Keys | Action |
| --- | --- |
| `Tab` / `Shift+Tab` | Start completion or cycle forward or backward |
| `Ctrl+Space` | Show completion |
| `Ctrl+n` / `Right` | Select the next suggestion |
| `Ctrl+p` / `Left` | Select the previous suggestion |
| `Ctrl+y` | Accept the selected suggestion |
| `Ctrl+e` | Cancel completion |
| `End` | Hide the completion menu |

### Git (Gitsigns)

These mappings are available in buffers where Gitsigns attaches.

| Keys | Action |
| --- | --- |
| `[c` / `]c` | Jump to the previous or next Git hunk. In diff mode, use Neovim’s diff navigation |
| `Space h s` | Stage the current hunk or the Visual selection |
| `Space h r` | Reset the current hunk or the Visual selection |
| `Space h S` | Stage the current buffer |
| `Space h R` | Reset changes in the current buffer |
| `Space h p` | Preview the hunk in a popup |
| `Space h i` | Preview the hunk inline |
| `Space h b` | Show Git blame details for the current line |
| `Space h d` | Diff against the current base (the index by default) |
| `Space h D` | Diff against `~` (the parent of HEAD) |
| `Space h q` | List hunks in the current file in quickfix |
| `Space h Q` | List hunks across the repository in quickfix |
| `Space t b` | Toggle current-line blame |
| `Space t w` | Toggle word diff within changed lines |
| `ih` | Select a hunk in Visual or Operator-pending mode, for example `yih` to yank it |

### Text objects and surroundings

With mini.ai, follow the prefix with a text-object identifier such as `)` for
parentheses or `q` for quotes. Use the text objects in Visual or Operator-pending
mode. For example, `va)` selects parentheses and their contents, and `yiiq`
yanks inside the next quoted string.

| Keys | Action |
| --- | --- |
| `a` / `i` | Select around or inside a text object |
| `aa` / `ii` | Select around or inside the next text object |
| `al` / `il` | Select around or inside the previous text object |
| `g[` / `g]` | Move to the left or right edge of a text object |
| `sa` | Add surroundings in Normal or Visual mode, for example `saiw)` wraps the current word in parentheses |
| `sd` | Delete surroundings, for example `sd'` removes single quotes |
| `sr` | Replace surroundings, for example `sr)'` changes parentheses to single quotes |
| `sf` / `sF` | Find a surrounding delimiter to the right or left |
| `sh` | Highlight surrounding delimiters |

For mini.surround’s delete, replace, find, and highlight commands, append `l` or
`n` to the command prefix to target the previous or next surrounding. See
`:help MiniAi-builtin-textobjects` and `:help MiniSurround-surrounding-specification` for identifiers.

### Optional debugger

Enable `require 'kickstart.plugins.debug'` in `init.lua` to use these mappings.

| Keys | Action |
| --- | --- |
| `F5` | Start or continue debugging |
| `F1` | Step into |
| `F2` | Step over |
| `F3` | Step out |
| `F7` | Toggle the debugger UI |
| `Space b` | Toggle a breakpoint |
| `Space B` | Set a conditional breakpoint |

## Markdown preview

Open a Markdown file and press `Space m p` in normal mode to start or stop the
live preview in your browser. You can also run `:MarkdownPreviewToggle`.
Neovim installs the preview server using Node.js and npm when it installs or
updates the plugin.

## Upstream Kickstart.nvim notes

## Introduction

A starting point for Neovim that is:

* Small
* Single-file
* Completely Documented

**NOT** a Neovim distribution, but instead a starting point for your configuration.

## Installation

### Install Neovim

Kickstart.nvim targets *only* the latest
['stable'](https://github.com/neovim/neovim/releases/tag/stable) and latest
['nightly'](https://github.com/neovim/neovim/releases/tag/nightly) of Neovim.
If you are experiencing issues, please make sure you have at least the latest
stable version. Most likely, you want to install neovim via a [package
manager](https://github.com/neovim/neovim/blob/master/INSTALL.md#install-from-package).
To check your neovim version, run `nvim --version` and make sure it is not
below the latest
['stable'](https://github.com/neovim/neovim/releases/tag/stable) version. If
your chosen install method only gives you an outdated version of neovim, find
alternative [installation methods below](#alternative-neovim-installation-methods).

### Install External Dependencies

External Requirements:
- Basic utils: `git`, `make`, `unzip`, C Compiler (`gcc`)
- [ripgrep](https://github.com/BurntSushi/ripgrep#installation),
  [fd-find](https://github.com/sharkdp/fd#installation)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md#installation)
- Clipboard tool (xclip/xsel/win32yank or other depending on the platform)
- A [Nerd Font](https://www.nerdfonts.com/): optional, provides various icons
  - if you have it set `vim.g.have_nerd_font` in `init.lua` to true
- Emoji fonts (Ubuntu only, and only if you want emoji!) `sudo apt install fonts-noto-color-emoji`
- Language Setup:
  - If you want to write Typescript, you need `npm`
  - If you want to write Golang, you will need `go`
  - etc.

> [!NOTE]
> See [Install Recipes](#Install-Recipes) for additional Windows and Linux specific notes
> and quick install snippets

### Install Kickstart

> [!NOTE]
> [Backup](#FAQ) your previous configuration (if any exists)

Neovim's configurations are located under the following paths, depending on your OS:

| OS | PATH |
| :- | :--- |
| Linux, MacOS | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |
| Windows (cmd)| `%localappdata%\nvim\` |
| Windows (powershell)| `$env:LOCALAPPDATA\nvim\` |

#### Recommended Step

Create your own copy of this repo using GitHub's
["Use this template"](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)
button so that you have your own copy that you can modify, then install by
cloning your new repo to your machine using one of the commands below,
depending on your OS.

Alternatively, you can [fork](https://docs.github.com/en/get-started/quickstart/fork-a-repo)
this repo if you prefer an easy upstream sync path (e.g., keeping your config
on a separate branch and fast-forwarding `master` from upstream). See the
[discussion in #1740](https://github.com/nvim-lua/kickstart.nvim/issues/1740)
for the tradeoffs between the two approaches.

> [!NOTE]
> Your repo's URL will be something like this:
> `https://github.com/<your_github_username>/kickstart.nvim.git`

You likely want to remove `nvim-pack-lock.json` from your repo's `.gitignore`
file too - it's ignored in the kickstart repo to make maintenance easier, but
it's recommended to track it in version control (see `:help vim.pack-lockfile`).

#### Clone kickstart.nvim

> [!NOTE]
> If following the recommended step above (i.e., creating your own repo from
> the template or fork), replace `nvim-lua` with `<your_github_username>`
> in the commands below

<details><summary> Linux and Mac </summary>

```sh
git clone https://github.com/nvim-lua/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

</details>

<details><summary> Windows </summary>

If you're using `cmd.exe`:

```
git clone https://github.com/nvim-lua/kickstart.nvim.git "%localappdata%\nvim"
```

If you're using `powershell.exe`

```
git clone https://github.com/nvim-lua/kickstart.nvim.git "${env:LOCALAPPDATA}\nvim"
```

</details>

### Post Installation

Start Neovim

```sh
nvim
```

That's it! `vim.pack` will install all the plugins from your config. Use
`:lua vim.pack.update(nil, { offline = true })` to inspect plugin state and
`:lua vim.pack.update()` to fetch updates (`:write` applies updates, `:quit`
cancels them).

#### Read The Friendly Documentation

Read through the `init.lua` file in your configuration folder for more
information about extending and exploring Neovim. That also includes
examples of adding popularly requested plugins.

> [!NOTE]
> For more information about a particular plugin check its repository's documentation.


### Getting Started

[The Only Video You Need to Get Started with Neovim](https://youtu.be/m8C0Cq9Uv9o)

### FAQ

* What should I do if I already have a pre-existing Neovim configuration?
  * You should back it up and then delete all associated files.
  * This includes your existing init.lua and the Neovim files in `~/.local`
    which can be deleted with `rm -rf ~/.local/share/nvim/`
* Can I keep my existing configuration in parallel to kickstart?
  * Yes! You can use [NVIM_APPNAME](https://neovim.io/doc/user/starting.html#%24NVIM_APPNAME)`=nvim-NAME`
    to maintain multiple configurations. For example, you can install the kickstart
    configuration in `~/.config/nvim-kickstart` and create an alias:
    ```
    alias nvim-kickstart='NVIM_APPNAME="nvim-kickstart" nvim'
    ```
    When you run Neovim using `nvim-kickstart` alias it will use the alternative
    config directory and the matching local directory
    `~/.local/share/nvim-kickstart`. You can apply this approach to any Neovim
    distribution that you would like to try out.
* What if I want to "uninstall" this configuration:
  * Remove your config directory and local data directory (for example,
    `~/.config/nvim` and `~/.local/share/nvim`).
* Why is the kickstart `init.lua` a single file? Wouldn't it make sense to split it into multiple files?
  * The main purpose of kickstart is to serve as a teaching tool and a reference
    configuration that someone can easily use to `git clone` as a basis for their own.
    As you progress in learning Neovim and Lua, you might consider splitting `init.lua`
    into smaller parts. A fork of kickstart that does this while maintaining the
    same functionality is available here:
    * [kickstart-modular.nvim](https://github.com/dam9000/kickstart-modular.nvim)
  * Discussions on this topic can be found here:
    * [Restructure the configuration](https://github.com/nvim-lua/kickstart.nvim/issues/218)
    * [Reorganize init.lua into a multi-file setup](https://github.com/nvim-lua/kickstart.nvim/pull/473)

### Install Recipes

Below you can find OS specific install instructions for Neovim and dependencies.

After installing all the dependencies continue with the [Install Kickstart](#install-kickstart) step.

#### Windows Installation

<details><summary>Windows</summary>
<details><summary>Chocolatey Install</summary>

Install [chocolatey](https://chocolatey.org/install)
Either follow the instructions on the page or use `winget`,
Run in cmd as **admin**:
```
winget install --accept-source-agreements chocolatey.chocolatey
```
</details>

With _Chocolatey_ already installed, use the below. See additional detail for minimal installs or non standard installs.
```
choco install -y neovim git ripgrep wget fd unzip gzip tree-sitter visualstudio2026buildtools visualstudio2026-workload-vctools mingw make
```
<details><summary>Windows Detail</summary>
<details><summary>General Dependencies</summary>

```
choco install -y neovim git ripgrep wget fd unzip gzip tree-sitter
```
</details>
<details><summary>Windows Microsoft C++ Build Tools</summary>

The tools are required by the `tree-sitter` command line tool which is used by the `nvim-treesitter` plugin. This is the recommended way for a typical Windows install outside of _MSYS2_ , _Git Bash_, etc.

The below installs the base build tools and the [_Microsoft_](https://learn.microsoft.com/en-us/visualstudio/install/workload-component-id-vs-build-tools?view=visualstudio) recommended _Visual C_ workload and components. Installing it this way is recommended by the _Chocolatey_ package maintainer and allows for easier upgrades, etc. The dependency requires the compiler ( e.g. `cl.exe` ) and header files like `stdlib.h` in the _Windows_ SDK.
```
choco install -y visualstudio2026buildtools visualstudio2026-workload-vctools
```
<details><summary>Check Previous Install</summary>

If you already are a _Visual Studio_ user with _C_ workloads, you may not require the build tools. You can check your installation with the below to make sure the applicable workload and components are available. It should output something like _Visual Studio Community_ or _Microsoft Visual Studio Build Tools_. If you don't receive any output and you aren't using preview builds, etc, you may need to install the tools.
```
powershell -NoExit -Command "& 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe' -latest -sort -products * -requires Microsoft.VisualStudio.Workload.VCTools Microsoft.VisualStudio.Component.VC.Tools.x86.x64 Microsoft.VisualStudio.Component.Windows11SDK.26100 -property displayName -format value"
```

If you do not have the `vswhere.exe` binary in that location you can download the [`release`](https://github.com/microsoft/vswhere) directly. It is available too with `choco install vswhere -y`.
</details>

<details><summary>Minimal Install</summary>

The below will install the minimum required for a successful config. If one wants to upgrade or add additional components, it may be necessary to install the `visualstudio2026-workload-vctools` later or use the _Visual Studio Installer_.
```
choco install visualstudio2026buildtools -y --package-parameters "--add Microsoft.VisualStudio.Workload.VCTools --add Microsoft.VisualStudio.Component.VC.Tools.x86.x64 --add Microsoft.VisualStudio.Component.Windows11SDK.26100"
```
</details>
</details>
<details><summary>telescope-fzf-native.nvim with Microsoft C++ Build Tools and CMake</summary>
Kickstart's default config is make-only for `telescope-fzf-native.nvim`.
If `make` is unavailable, the plugin is skipped.

Recommended: install `make` (see the chocolatey section below).

If you want a CMake-only setup, customize `init.lua` in two places:

1. Include `telescope-fzf-native.nvim` when `cmake` is available:

```lua
if vim.fn.executable 'make' == 1 or vim.fn.executable 'cmake' == 1 then
  table.insert(plugins, gh 'nvim-telescope/telescope-fzf-native.nvim')
end
```

2. In the `PackChanged` hook, use CMake when `make` is unavailable:

```lua
if name == 'telescope-fzf-native.nvim' then
  if vim.fn.executable 'make' == 1 then
    run_build(name, { 'make' }, ev.data.path)
  elseif vim.fn.executable 'cmake' == 1 then
    run_build(name, { 'cmake', '-S.', '-Bbuild', '-DCMAKE_BUILD_TYPE=Release' }, ev.data.path)
    run_build(name, { 'cmake', '--build', 'build', '--config', 'Release', '--target', 'install' }, ev.data.path)
  end
  return
end
```

See `telescope-fzf-native` documentation for [build details](https://github.com/nvim-telescope/telescope-fzf-native.nvim#installation).
</details>
<details><summary>telescope-fzf-native.nvim with gcc/make using chocolatey</summary>
Alternatively, one can install gcc and make which don't require changing the config,
the easiest way is to use choco:

Install all requirements ( i.e. `gcc` and `make` ) using choco, exit the previous cmd and
open a new one so that choco path is set, and run in cmd as **admin**:

```
choco install -y mingw make
```
</details>
</details>
</details>
<details><summary>WSL (Windows Subsystem for Linux)</summary>

```
wsl --install
wsl
sudo add-apt-repository ppa:neovim-ppa/unstable -y
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip neovim
```
</details>

#### Linux Install
<details><summary>Ubuntu Install Steps</summary>

```
sudo add-apt-repository ppa:neovim-ppa/unstable -y
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip neovim
```
</details>
<details><summary>Debian Install Steps</summary>

```
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip curl

# Now we install nvim
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo mkdir -p /opt/nvim-linux-x86_64
sudo chmod a+rX /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz

# make it available in /usr/local/bin, distro installs to /usr/bin
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/
```
</details>
<details><summary>Fedora Install Steps</summary>

```
sudo dnf install -y gcc make git ripgrep fd-find tree-sitter-cli unzip neovim
```
</details>

<details><summary>Arch Install Steps</summary>

```
sudo pacman -S --noconfirm --needed gcc make git ripgrep fd tree-sitter-cli unzip neovim
```
</details>

<details><summary>Alpine Install Steps</summary>

> [!CAUTION]
> Neovim works fine on Alpine, but some tooling appears incompatible with musl
> (lua-language-server, etc., check `:Mason` or `:MasonLog`).
> Quickfix Lua-LSP-Support: `:%s/lua_ls/emmylua_ls`

```shell
sudo apk add gcc make git fd ripgrep tree-sitter-cli unzip bash gzip curl musl-dev neovim-doc neovim
```

</details>

### Alternative neovim installation methods

For some systems it is not unexpected that the [package manager installation
method](https://github.com/neovim/neovim/blob/master/INSTALL.md#install-from-package)
recommended by neovim is significantly behind. If that is the case for you,
pick one of the following methods that are known to deliver fresh neovim versions very quickly.
They have been picked for their popularity and because they make installing and updating
neovim to the latest versions easy. You can also find more detail about the
available methods being discussed
[here](https://github.com/nvim-lua/kickstart.nvim/issues/1583).


<details><summary>Bob</summary>

[Bob](https://github.com/MordechaiHadad/bob) is a Neovim version manager for
all platforms. Simply install
[rustup](https://rust-lang.github.io/rustup/installation/other.html),
and run the following commands:

```bash
rustup default stable
rustup update stable
cargo install bob-nvim
bob use stable
```

</details>

<details><summary>Homebrew</summary>

[Homebrew](https://brew.sh) is a package manager popular on Mac and Linux.
Simply install using [`brew install`](https://formulae.brew.sh/formula/neovim).

</details>

<details><summary>Flatpak</summary>

Flatpak is a package manager for applications that allows developers to package their applications
just once to make it available on all Linux systems. Simply [install flatpak](https://flatpak.org/setup/)
and setup [flathub](https://flathub.org/setup) to [install neovim](https://flathub.org/apps/io.neovim.nvim).

</details>

<details><summary>asdf and mise-en-place</summary>

[asdf](https://asdf-vm.com/) and [mise](https://mise.jdx.dev/) are tool version managers,
mostly aimed towards project-specific tool versioning. However both support managing tools
globally in the user-space as well:

<details><summary>mise</summary>

[Install mise](https://mise.jdx.dev/getting-started.html), then run:

```bash
mise plugins install neovim
mise use neovim@stable
```

</details>

<details><summary>asdf</summary>

[Install asdf](https://asdf-vm.com/guide/getting-started.html), then run:

```bash
asdf plugin add neovim
asdf install neovim stable
asdf set neovim stable --home
asdf reshim neovim
```

</details>

</details>
