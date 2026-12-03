# Dotfiles

Managed with chezmoi. The first target is macOS with MacPorts; `home/` is the chezmoi source root.

## Setup on macOS

1. Install [MacPorts](https://www.macports.org/install.php) in its default prefix (`/opt/local`), then bootstrap chezmoi:

   ```sh
   sudo /opt/local/bin/port install chezmoi
   ```

2. Preview and apply this checkout:

   ```sh
   /opt/local/bin/chezmoi --source="$HOME/dotfiles" diff
   /opt/local/bin/chezmoi --source="$HOME/dotfiles" apply
   ```

On the first apply and when the rendered installer changes, chezmoi installs missing ports listed in [`home/.chezmoidata/macports.yaml`](home/.chezmoidata/macports.yaml). The installer may prompt for `sudo`. It only requests installation of missing ports; it does not run upgrade or uninstall commands. On other platforms it does nothing.

The package list installs `fnm`, not Node.js itself. Chezmoi hooks install Rex, Raycast, and Karabiner if they are missing.

## Nushell

The shell config uses Nushell's default macOS directory (`~/Library/Application Support/nushell`). The two-sided prompt keeps the old colors, exit-status indicator, and Git status bubbles without requiring a multiplexer or a Git-status plugin. Use a Nerd Font in Rex to render the icons.

Nushell uses vi editing mode, with a line cursor in insert mode and a block cursor in normal mode. Chezmoi generates the Atuin autoload script after applying the shell files. `Ctrl+R` opens Atuin history; the Up Arrow keeps its normal behavior. `Ctrl+F` accepts a history suggestion (or moves right if there is none). `Ctrl+E` opens Neovim in the current directory. Setup does not import history or log in to Atuin sync.

In a fresh Nushell session, run `fnm install --lts --use` to install and activate Node.js. For a project with an `.envrc`, review the file and run `direnv allow` once to enable it. Carapace provides Tab completions for external commands.

Run `rex-project` in Nushell to select a Git or Jujutsu project with `fzf`. It searches `~/development` (or `--root <path>`) plus `~/dotfiles`. The currently attached Rex session is excluded. Projects with other existing path-labeled Rex sessions appear first, ranked by recency; remaining projects are ranked by Rander's frecency score. The launcher reuses a matching session or creates a shell session in the project and records successful selections. Without Rander, it falls back to alphabetical ordering within the two groups. If multiple Rex apps are connected, choose the destination app or supply `--client <id>`. Rex Remote Control must be enabled for session switching. Chezmoi builds `rander` from a pinned source revision and installs it into `~/.local/bin`; on macOS, its frecency database uses `~/Library/Application Support/rander` (or an absolute `XDG_STATE_HOME`). The database is local and not tracked. In Rex, press `Ctrl+A`, then `Ctrl+Space` to open the launcher in a floating pane. Plain `Ctrl+Space` still reaches Neovim; press `Ctrl+A` twice to send one `Ctrl+A` to the current terminal.

## Rex

Chezmoi installs the verified universal Rex preview build 2200 on macOS 15 or newer if Rex is missing from `/Applications` and `~/Applications`. Existing copies and application settings are left alone. Open Rex once, set its default shell to `/opt/local/bin/nu`, and enable Remote Control for the project launcher. Rex provides its own CLI; use its built-in updater for subsequent releases.

## Neovim

Chezmoi deploys the config to `~/.config/nvim`. Review `chezmoi diff` before applying if you already have a Neovim config. On first launch, `vim.pack` downloads the plugin revisions in `nvim-pack-lock.json`.

`Ctrl+Space` opens the file picker. With Rander installed, it prioritizes other open files by recency and then ranks remaining files by frecency within the working directory. It records visits to normal file buffers and excludes the current file from this picker. Hidden/ignored toggles and switching to live grep still work. Without Rander, Snacks' built-in frecency ranking is used.

On interactive startup, `nvim-treesitter` installs missing parsers for Bash, CSS, Go, HTML, JavaScript/JSX, JSON, Python, Rust, TOML, TypeScript/TSX, and YAML in the background. Headless runs don't install parsers.

Use `:TSInstall <language>` for additional languages and `:TSUpdate` after updating `nvim-treesitter`.

Use `:Mason` to install optional editor tools. Restart Neovim after installing a language server so the config can detect it. Lean support uses an existing Elan toolchain; it does not install Lean.

## Karabiner

Chezmoi installs [Karabiner-Elements](https://karabiner-elements.pqrs.org/) 17.0.0 on macOS 13 or newer if there is no existing copy or installation receipt. It checks the official download checksum and notarized installer signature before running the system installer with `sudo`. Existing installations are not upgraded or repaired automatically.

After applying, open Karabiner and approve any required system extension and input permissions in macOS. Enable the four **Sander's keyboard layers** rules in **Complex Modifications**. Chezmoi adds the rules without replacing your Karabiner profile.

Tap `;` to type it, or hold it with `A W E R S D F X C V` for `! @ # $ % ^ & * ( )` on a US layout. Right Shift stays a normal Shift key, and the rules leave the physical `1`–`8` keys alone.

## Window management

Chezmoi installs `~/.config/skhd/skhdrc` for app-switching shortcuts. After applying, grant skhd Accessibility access and run `/opt/local/bin/skhd --start-service`. `Option+A` activates Google Chrome without opening another window if it is already running; `Option+F` opens or focuses Rex. Neither shortcut moves or resizes windows.

## Raycast

Chezmoi installs Raycast to `/Applications` when writable, or `~/Applications` otherwise. It verifies the official download and leaves existing copies alone. Intel Macs get the compatible Raycast 1 build; Apple Silicon Macs get Raycast 2, which requires macOS Tahoe or later. Open Raycast yourself to finish its onboarding.

## Pi

If Pi is missing, chezmoi runs the [official installer](https://pi.dev/install.sh) before deploying the configuration. It installs the latest managed release with locked dependencies and uses a private Node runtime if needed, without Homebrew. Run the initial apply in a terminal to confirm any installer prompts. Existing Pi installations are left alone; use `pi update` to update Pi separately. The Nushell config adds the managed launcher directory to PATH.

Chezmoi installs missing Pi packages from [`home/.chezmoidata/pi.yaml`](home/.chezmoidata/pi.yaml) using `pi install`, without replacing existing agent settings. The question extension enables interactive structured questions and choice dialogs. `pi-web-access` provides web search and page extraction. The Plannotator Pi extension adds browser-based plan and code reviews; its standalone CLI and Inbox are separate installations. Both web access and Plannotator retain their existing unpinned package declarations. Chezmoi enables Pi's built-in `codemode` alongside the existing default tools, without changing the configured codemode presentation mode or unrelated settings.

[Prepare-copy](https://github.com/SanderMeij/pi-prepare-copy) stages labeled paste-ready snippets. Press `Ctrl+F` to copy one, or use `/copy-ready`. With multiple choices, use `Ctrl+P` / `Ctrl+N` or the arrow keys to select a snippet. The installer pins the extension revision and merges `tui.editor.cursorRight: ["right"]` into Pi's `keybindings.json`, leaving other actions intact. Right Arrow still moves the cursor. Pi's built-in menus, including slash-command completion, also accept `Ctrl+P` / `Ctrl+N` alongside the arrow keys. When no menu is open, those keys browse prompt history. `Ctrl+G` opens the prompt in Neovim (`externalEditor: nvim`). Model cycling forward moves to `Ctrl+Shift+N`; session path and named-session filters use `Alt+P` / `Alt+N`, and the scoped-model provider toggle uses `Alt+T`. Reload Pi after installing a new package or changing bindings.

## Version control

Git and Jujutsu use the same identity from [`home/.chezmoidata/vcs.yaml`](home/.chezmoidata/vcs.yaml) and use Neovim to edit commit messages. Per-repository settings can still override these defaults.

## Containers

MacPorts installs the Docker CLI, Buildx for `docker build`, and Colima for a local Docker engine. Start or stop the engine on demand with `colima start` and `colima stop`. Once it is running, `docker run --rm hello-world` and `docker build -t my-image .` (from a directory containing a Dockerfile) work normally.
