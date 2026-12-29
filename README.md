# Dotfiles

Settings, scripts and install steps for my computers. The main one is an Arch Linux laptop running Hyprland. A Mac shares the terminal tools, and there is an older Windows setup.

- [Quick reference](#quick-reference): the commands and keys you need most
- [What's in here](#whats-in-here)
- [How configs reach your computer](#how-configs-reach-your-computer): read this before editing anything
- [Set up a new Arch computer](#set-up-a-new-arch-computer)
- [Set up a Mac](#set-up-a-mac)
- [Windows](#windows)
- [Good to know](#good-to-know)
- [Backups](#backups): not fully set up yet
- [When something goes wrong](#when-something-goes-wrong)

> **Not me?** Some files contain my username, monitors and keyboard. Go through [Change these first](#change-these-first) before you install.

## Quick reference

### Commands

| I want to | Do this |
| --- | --- |
| Change a config on Arch | Edit it in `~/dotfiles`. It is live already, though some apps need a restart |
| Add, move or delete a config file on Arch | Make the change, then `cd ~/dotfiles && make arch` |
| Apply changes on the Mac | `cd ~/dotfiles && make mac` |
| Apply changes to `/etc` on Arch | `cd ~/dotfiles/unix/os/linux/arch && make etc`, then reboot |
| Install one group of programs on Arch | `cd ~/dotfiles/unix/os/linux/arch && make <target>`, such as `make docker` |
| Update Arch | `paru -Syu`. After a Hyprland update, also run `hyprpm update` |

### Hyprland keys

`Super` is the Windows key. Caps Lock acts as Escape.

| Keys | Action |
| --- | --- |
| `Super+Enter` | Terminal (Ghostty) |
| `Super+Space` | App launcher (Fuzzel) |
| `Super+Q` | Close the window |
| `Super+F` | Float the window, or tile it again |
| `Super+H/J/K/L` or arrows | Move focus. Add `Shift` to move the window |
| `Super+1` to `0` | Go to workspace 1 to 10. Add `Shift` to send the window there |
| `Super+P` | Previous workspace |
| `Super+S` | Scratchpad. Add `Shift` to send the window there |
| `Super+B` | Hide or show the bar |
| `Super+N` | Notification panel |
| `Super+E` | Write text in Neovim. It is copied when you quit |
| `Alt+Space` | Start dictation. Press again to stop, `Esc` to cancel |
| `Alt+B` | Bar menu: bar style, Bluetooth, Wi-Fi, brightness, volume |
| `Alt+R` | Resize menu |
| `Alt+S` | Screenshot menu |
| `Alt+Q` | Power menu: lock, suspend, log out, reboot, power off |

The bar shows the keys for each `Alt` menu while it is open. All keys are in [`keybinds.lua`](unix/os/linux/config/hypr/keybinds.lua).

### Terminal keys

- **Zellij** starts locked, so keys go to the program inside it. Press `Ctrl+G` to unlock it, then `p` for panes, `t` for tabs or `o` for sessions. `Esc` locks it again. `Alt+H/J/K/L` moves between panes and `Alt+N` opens one, even while locked.
- **fish** uses Vi keys. `Ctrl+R` searches history, `Ctrl+T` finds files, `Alt+C` jumps to a folder and `Ctrl+D` accepts the suggestion.
- **fish abbreviations** expand when you press space, so you see the full command before running it. Examples: `gs` for `git status`, `ga` to pick files to add, `e.` to find and edit a file in this repository. Type `abbr` to list them all.
- **Neovim** is [LazyVim](https://www.lazyvim.org/). Press `Space` and wait to see the available keys. `Space w` saves without formatting.

## What's in here

| Path | Contents |
| --- | --- |
| [`Makefile`](Makefile) | Puts configs in place: `make arch`, `make mac`, `make windows` |
| [`backgrounds/`](backgrounds) | Wallpaper |
| [`unix/config/`](unix/config) | Configs shared by Arch and the Mac: fish, Neovim, Git, Ghostty, Zellij, lf, zathura, GitHub CLI |
| [`unix/config-personal/`](unix/config-personal) | Extras for personal computers: Git name and email, more abbreviations |
| [`unix/config-nonpersonal/`](unix/config-nonpersonal) | Used instead on any other computer |
| [`unix/scripts/`](unix/scripts) | Scripts that go in `~/bin` |
| [`unix/os/linux/config/`](unix/os/linux/config) | Linux only: Hyprland, Waybar, swaync, Fuzzel, voxtype, apy |
| [`unix/os/linux/etc/`](unix/os/linux/etc) | System settings for `/etc`: sleep, login, battery, services |
| [`unix/os/linux/usr/local/bin/`](unix/os/linux/usr/local/bin) | Backup scripts |
| [`unix/os/linux/nvidia/`](unix/os/linux/nvidia) | Only for computers with an NVIDIA card |
| [`unix/os/linux/arch/Makefile`](unix/os/linux/arch/Makefile) | Installs programs on Arch |
| [`unix/os/mac/`](unix/os/mac) | Mac only: AeroSpace, Karabiner, apy, and a Makefile that installs programs |
| [`windows/`](windows) | Older Windows setup: komorebi, yasb, Fluent Search, AutoHotkey |

### The main programs on Arch

| Job | Program |
| --- | --- |
| Login screen | Ly |
| Windows and workspaces | Hyprland |
| Bar | Waybar, in two styles: Islands and Minimal |
| Notifications | swaync |
| Launcher | Fuzzel |
| Wallpaper | hyprpaper |
| Idle and lock screen | hypridle and physlock |
| Screenshots | Hyprshot, with Satty to mark them up |
| Terminal, multiplexer and shell | Ghostty, Zellij and fish |
| Editor | Neovim |
| Files | lf |
| Browser | Zen |
| Dictation | voxtype |
| Git worktrees | `wt` (worktrunk) |
| Language versions | mise, plus nvm for Node |
| Packages | paru |

### Scripts in `~/bin`

| Script | What it does |
| --- | --- |
| `bar-style.sh` | Starts, hides or restyles the bar. Notifications follow its style |
| `edit-in-nvim.sh` | Opens Neovim in a window and copies what you write (`Super+E`) |
| `voxtype-jarvis.sh` | Sends dictation that starts with "Jarvis" to an AI. See [Dictation](#dictation) |
| `add-flashcards-to-anki.sh` | Adds `question :: answer` lines from a note to Anki, using apy |
| `make-config.sh` | Runs `make arch` or `make mac`, whichever fits. The fish abbreviation is `mc` |

## How configs reach your computer

**Arch uses links.** `make arch` links the files in `~/.config` and `~/bin` to this repository with [GNU Stow](https://www.gnu.org/software/stow/), so an edit here is live straight away. It works the other way too: a program that changes its own config changes this repository, so check `git status` now and then.

- Run `make arch` again after adding, moving or deleting a file.
- It stops without changing anything if a normal file is in the way. Move that file away and try again.
- `make unlink` removes the links. Your configs are then missing until you run `make arch` again.
- Keep the repository at `~/dotfiles`. The wallpaper and some shortcuts expect it there.

**Some files on Arch are copied instead:**

| Files | Why | How to update them |
| --- | --- | --- |
| `mimeapps.list`, `gh/config.yml` | Other programs rewrite them | Copied only if missing. Delete the live file, then run `make arch` |
| `user-dirs.*` | Other programs rewrite them | `make arch` |
| `/etc` | Must belong to root | `make etc` in `unix/os/linux/arch` |
| Backup scripts in `/usr/local/bin` | Run as root, so only root may edit them | `make backups` in `unix/os/linux/arch` |

**The Mac copies everything.** Run `make mac` after every change here. It overwrites the files in `~/.config`, so an edit made only on the Mac is lost, and it does not remove files that were deleted here.

### Personal and other computers

`IS_PERSONAL` decides between `config-personal` and `config-nonpersonal`. The Arch install sets it to `true`. If it isn't set, `make arch` and `make mac` use `config-nonpersonal`. After that, fish remembers the choice.

To switch an Arch computer, run these from `~/dotfiles`, then open a new terminal:

```shell
make unlink
make arch IS_PERSONAL=false   # or true
```

### Git name and email

Shared Git settings are in [`unix/config/git/config`](unix/config/git/config). Only personal computers get a name and email from this repository. On any other computer, set them in `~/.gitconfig`, which wins over the shared file:

```shell
touch ~/.gitconfig
git config --global user.name "YOUR_NAME"
git config --global user.email "YOUR_EMAIL"
```

Don't skip `touch`. Without `~/.gitconfig`, Git writes to `~/.config/git/config`, which on Arch is this repository.

## Set up a new Arch computer

These steps are for a computer where `archinstall` has just finished.

### Change these first

Skip this if you are me, on the same laptop. Otherwise, make your own copy of the repository, clone that one instead, and check these files:

| What | Where |
| --- | --- |
| Username `jon` and `/home/jon` | `lockscreen.service`, `tts.service`, `backup-*.service` and `getty@tty1.service.d/` in [`unix/os/linux/etc/systemd/system/`](unix/os/linux/etc/systemd/system) |
| Git name and email | [`unix/config-personal/git/identity`](unix/config-personal/git/identity) |
| GitHub username | `gsetup` in [`02-functions.fish`](unix/config/fish/conf.d/02-functions.fish) |
| Monitors and their workspaces | [`hyprland.lua`](unix/os/linux/config/hypr/hyprland.lua). `hyprctl monitors` lists yours |
| Keyboard layout (British) | [`input.lua`](unix/os/linux/config/hypr/input.lua) |
| Battery charge limits | [`00-bat.conf`](unix/os/linux/etc/tlp.d/00-bat.conf) |
| Notes folder | [`obsidian.lua`](unix/config/nvim/lua/plugins/obsidian.lua) |

### 1. Set up Wi-Fi

If Wi-Fi is not set up after installation, set it up yourself ([source](https://unix.stackexchange.com/questions/736703/waiting-for-iwd-to-start)).

1. Run `iwctl`.
    - If you get "Waiting for IWD to start", run `sudo systemctl start iwd` to start it.
2. List the Wi-Fi adapters with `device list`.
3. Scan for networks with `station <WIFI_ADAPTER> scan`.
    - The adapter is most likely "wlan0".
4. List the networks with `station <WIFI_ADAPTER> get-networks`.
5. Note the network you want to connect to.
    - It is most likely "XYQ1G2WORLD".
6. Connect with `station <WIFI_ADAPTER> connect <WIFI_NETWORK>`.
7. Enter the network's passphrase.
8. Leave with `exit`.

Once Hyprland is running, use `Alt+B` then `W` instead.

### 2. Set up GitHub

The repository is cloned over SSH, so GitHub needs a key from this computer. A fresh install has no browser or clipboard yet, so let the GitHub CLI do it:

```shell
sudo pacman -S --needed git openssh github-cli
gh auth login
```

Choose GitHub.com, then SSH, and let it generate a new key. It shows a code to enter at <https://github.com/login/device>, which you can open on your phone.

<details>
<summary>By hand, if you already have a desktop</summary>

[Source](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

1. Get your GitHub email and run the following in bash:

    ```shell
    ssh-keygen -t ed25519 -C "YOUR_EMAIL_HERE"
    eval "$(ssh-agent -s)" && ssh-add ~/.ssh/id_ed25519
    wl-copy < ~/.ssh/id_ed25519.pub
    ```

2. Go to the [GitHub Keys page](https://github.com/settings/keys) > New SSH key.
3. Add your device name and paste the public key.

</details>

### 3. Install everything

Switch to a second console with `Ctrl+Alt+F2` and log in there. The install starts the Ly login screen on the first console, which would stop an install running on it.

```shell
cd ~
git clone git@github.com:jrmallorca/dotfiles.git
cd ~/dotfiles/unix/os/linux/arch/
make init-archinstall-amd
```

It asks for your password a few times. If it stops partway, fix the problem and run the remaining targets by name. They are listed in order at the top of the [Arch Makefile](unix/os/linux/arch/Makefile).

There are other versions for other computers:

| Target | For |
| --- | --- |
| `init-archinstall-amd` | After `archinstall`, AMD graphics. The one I use |
| `init-archinstall-nvidia` | After `archinstall`, NVIDIA graphics. Doesn't install Ly |
| `init-amd`, `init-nvidia` | After a manual install. Also installs base packages, but not Ly, notes or dictation |
| `init-wsl` | Arch inside Windows (WSL) |

For a computer that isn't personal, add `IS_PERSONAL=false` to the command.

### 4. After the install

1. Reboot and log in through Ly.
2. Install the plugin that makes Anki see-through:

    ```shell
    hyprpm update
    hyprpm add https://github.com/micha4w/Hypr-DarkWindow
    hyprpm enable Hypr-DarkWindow
    hyprpm reload
    ```

    After a Hyprland update, run `hyprpm update` again.
3. Open `nvim` once and let it download its plugins.
4. If you want the "Jarvis" dictation commands, add a key. See [Dictation](#dictation).

### Extras

These are not part of the install. Run them with `make <target>` in `unix/os/linux/arch`.

- **Development:** `docker`, `java`, `csharp`, `postgres`, `flutter`, `qmk`
- **Apps:** `coms` (Teams and Discord), `signal`, `torrent`, `vm`, `waydroid`, `apy`
- **AI:** `ollama` (local models), `kokorotts` (text to speech)
- **System:** `snapper` (snapshots), `mountd` (prints steps for mounting a Windows drive), `gitgpgkeys` (a key for signing commits)

`kokorotts` only downloads the program. Start it with `sudo systemctl start tts`, or use `enable --now` to start it at every boot too.

## Set up a Mac

1. Set up a GitHub SSH key, then clone the repository to `~/dotfiles`.
2. Install the programs, then copy the configs:

    ```shell
    mkdir -p ~/.config ~/bin
    cd ~/dotfiles/unix/os/mac && make init
    cd ~/dotfiles && make mac
    ```

3. Set your [Git name and email](#git-name-and-email).
4. Follow the messages `make init` prints about AeroSpace, the window manager.

`make init` doesn't install everything that has a config here. Add these if you want them:

```shell
brew install zellij worktrunk
brew install --cask karabiner-elements
```

AeroSpace uses `Alt` where Hyprland uses `Super`: `Alt+H/J/K/L` moves focus, `Alt+1` to `0` changes workspace, and adding `Shift` moves the window. `Cmd+Enter` opens a terminal. Karabiner makes Caps Lock act as Escape when tapped and Control when held.

## Windows

This is an older setup, kept for reference. `make windows` copies the configs into your user folder, and needs a Unix-like shell with `make`. It doesn't install any programs. `startup.cmd` expects the repository to be at `%USERPROFILE%\dotfiles-work`.

## Good to know

### Login

Ly is the login screen, and it starts Hyprland. On a computer without Ly, logging in on the first console starts Hyprland instead, through [`04-autostart-wm.fish`](unix/config/fish/conf.d/04-autostart-wm.fish). Keep the `is-interactive` check in that file. Without it, logging out of Hyprland goes straight back in without a password.

### Sleep and lock

hypridle dims the screen after 2 minutes, locks it after 3 and turns it off after 3½. Closing the lid suspends the laptop, then hibernates it 10 minutes later. [`00-idle-action.conf`](unix/os/linux/etc/systemd/logind.conf.d/00-idle-action.conf) also asks the system to suspend after 3 minutes idle. Hibernation needs swap space, which this repository does not set up.

### Bar and notifications

`Alt+B` then `S` switches between the two bar styles. Each style is a folder in [`waybar/styles/`](unix/os/linux/config/waybar/styles), and both share [`modules.jsonc`](unix/os/linux/config/waybar/modules.jsonc). To add a style, add a folder there and run `make arch`. A file with the same name in [`swaync/styles/`](unix/os/linux/config/swaync/styles) styles the notifications to match.

### Colours

The theme is Gruvbox Material. To change it, edit each of these: Waybar's `colors.css`, swaync's `base.css`, Fuzzel's `fuzzel.ini`, the borders in `hyprland.lua`, Ghostty's `config`, Zellij's `config.kdl` and Neovim's `colorscheme.lua`.

### Neovim plugins

[`lazy-lock.json`](unix/config/nvim/lazy-lock.json) records the exact plugin versions. Updating plugins on Arch changes it here, so commit it afterwards. On another computer, run `:Lazy restore` to get the same versions.

### Dictation

voxtype turns speech into text on the laptop itself. If you start with "Jarvis", as in "Jarvis, make this formal: ...", [`voxtype-jarvis.sh`](unix/scripts/voxtype-jarvis.sh) sends your words to Groq, an online AI service, and types the answer. If you say "selection", "selected" or "highlighted", it sends the highlighted text too.

This needs a Groq key in a file outside the repository. The first command creates that file, and empties it if it already exists:

```shell
install -m 600 /dev/null ~/.config/voxtype/groq.key
nvim ~/.config/voxtype/groq.key
```

### Secrets

Never commit passwords, keys or tokens. They stay in Git's history even after you delete the file. Keep them in Bitwarden or in a file outside this repository.

### Further reading

- [Which compression to choose in mkinitcpio.conf](https://forum.endeavouros.com/t/which-compression-algorithm-to-choose-in-mkinitcpio-conf/10457)
- [Increasing battery life on an Arch laptop](https://austingwalters.com/increasing-battery-life-on-an-arch-linux-laptop-thinkpad-t14s/)

## Backups

> **Not fully set up yet.** Don't rely on these until you have finished the steps below and restored a file as a test.

The plan is to back up the home folder with [Kopia](https://kopia.io/):

| Script | Where to | When |
| --- | --- | --- |
| `backup-home.sh` | `/root/kopia-backup`, on the same disk | Every 15 minutes |
| `backup-backblaze-b2.sh` | Backblaze B2, online | Daily |
| `backup-local-storage.sh` | Copies `/root/kopia-backup` to a drive mounted at `/mnt/backup`, which must already hold a copy | By hand, with `sudo` |

### 1. Add the Bitwarden token

The scripts read their passwords from Bitwarden Secrets Manager. They need an access token in `/root/bws-access-token-env` ([source](https://www.baeldung.com/linux/systemd-services-environment-variables)).

1. Get the `bws` CLI from the [Bitwarden SDK GitHub releases page](https://github.com/bitwarden/sdk-sm/releases).
2. Move the `bws` file to `/usr/local/bin`.
3. Go to the [Bitwarden Secrets Manager website](https://vault.bitwarden.com/#/sm/65a6e97b-2468-40ec-98d4-b172014ff7c8).
    - (Optional) Go to the [machine accounts section](https://vault.bitwarden.com/#/sm/65a6e97b-2468-40ec-98d4-b172014ff7c8/machine-accounts) and revoke any existing machine accounts.
4. Press "+New", create a new machine account and copy its access token.
5. Create the file, readable only by root. The first command empties the file if it already exists:

    ```shell
    sudo install -m 600 /dev/null /root/bws-access-token-env
    sudoedit /root/bws-access-token-env
    ```

6. Put this line in it:

    ```
    BWS_ACCESS_TOKEN=<YOUR_ACCESS_TOKEN>
    ```

### 2. Create the backup storage and start the timers

The Backblaze B2 repository must already exist. When the first script asks for a password, use the one stored in Bitwarden, because the backups look it up there.

```shell
cd ~/dotfiles/unix/os/linux/
sudo ./usr/local/bin/initialise-home-backup.sh "$HOME"
cd arch && make backups
```

The scripts run as root, so they live in `/usr/local/bin`, where only root can edit them. After changing one, run `make backups` again.

### 3. Check that they work

```shell
systemctl list-timers 'backup-*'
sudo systemctl start backup-home.service
systemctl status backup-home.service
journalctl -u backup-home.service
```

Do the same for `backup-backblaze-b2.service`.

## When something goes wrong

| Problem | Try |
| --- | --- |
| `make arch` says a file is in the way | Move the file it names out of `~/.config` or `~/bin`, then run it again |
| A new config file does nothing | Run `make arch`, because new files aren't linked by themselves |
| A Hyprland plugin fails after an update | `hyprpm update`, then `hyprpm reload` |
| Hyprland doesn't start | Press `Ctrl+Alt+F3` for a console, log in and undo your last change with Git |
| The bar disappeared | `Super+B`, or run `bar-style.sh` |
| Dictation doesn't work | `systemctl --user restart voxtype`. After a fresh install, log out and back in first |
| Neovim plugins broke after an update | `git restore unix/config/nvim/lazy-lock.json`, then `:Lazy restore` in Neovim |
