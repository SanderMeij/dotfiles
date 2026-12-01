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

The package list installs `fnm`, not Node.js itself. Rex, Raycast, and Karabiner are not installed by this step.
