# Dotfiles

## Set up Wi-Fi

[Source](https://unix.stackexchange.com/questions/736703/waiting-for-iwd-to-start)

If Wi-Fi is not set up after installation, then we may need to set it up ourselves.

1. Input into terminal `iwctl`.
    - If you get "Waiting for IWD to start", execute `sudo systemctl start iwd` to start it.
2. List the WiFi adapters by inputting `device list`.
3. Scan for WiFi networks by inputting `station <WIFI_ADAPTER> scan`.
    - It is most likely "wlan0".
4. List the WiFi networks by inputting `station <WIFI_ADAPTER> get-networks`.
5. Note the network you want to connect to.
    - It is most likely "XYQ1G2WORLD"
6. Connect to the network by inputting `station <WIFI_ADAPTER> connect <WIFI_NETWORK>`.
7. Enter the passphrase of the WiFi network.
8. Exit out by inputting `exit`.

## Set up GitHub

[Source](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

1. Get your GitHub email and run the following:

```
ssh-keygen -t ed25519 -C "YOUR_EMAIL_HERE"
eval "$(ssh-agent -s)" && ssh-add ~/.ssh/id_ed25519
wl-copy < ~/.ssh/id_ed25519.pub
```

2. Navigate to [GitHub Keys page](https://github.com/settings/keys) > New SSH key.
3. Add your device name and paste the contents of the public key.

## Set up dotfiles

Run the following:

```shell
cd ~
git clone git@github.com:jrmallorca/dotfiles.git
cd ~/dotfiles/unix/os/linux/arch/
make init-archinstall-amd
```

There may be a few instances it asks for your password. Fill it in.

After the first login to Hyprland, install the plugin that makes Anki see-through:

```shell
hyprpm update
hyprpm add https://github.com/micha4w/Hypr-DarkWindow
hyprpm enable Hypr-DarkWindow
hyprpm reload
```

After a Hyprland update, run `hyprpm update` again.

### How configs are linked

On Arch, `make arch` links the files in `~/.config` and `~/bin` to this repository with GNU Stow, so an edit here is live straight away.

- Run `make arch` again after adding, moving or deleting a file.
- It stops without changing anything if a normal file is in the way. Move that file away and try again.
- `make unlink` removes the links.
- `mimeapps.list`, `gh/config.yml` and `user-dirs.*` are copied, because other programs rewrite them.

On the Mac, `make mac` still copies everything.

## Notes on scripts

A few scripts are run through `systemd` and require the `$BWS_ACCESS_TOKEN` secret. Create `bws-access-token-env` file that assigns `$BWS_ACCESS_TOKEN` to the value of your BitWarden Secrets Manager Access Token.

1. Get the `bws` CLI from the [Bitwarden SDK GitHub releases page](https://github.com/bitwarden/sdk-sm/releases).
2. Move the `bws` file to `/usr/local/bin`
3. `su`
4. `cd ~`
5. `touch bws-access-token-env`
6. Go to the [Bitwarden Secrets Manager website](https://vault.bitwarden.com/#/sm/65a6e97b-2468-40ec-98d4-b172014ff7c8).
  1. (Optional) Go to the [machine accounts section](https://vault.bitwarden.com/#/sm/65a6e97b-2468-40ec-98d4-b172014ff7c8/machine-accounts) and revoke any existing machine accounts.
7. Press "+New" button.
8. Create a new machine account.
9. `echo "BWS_ACCESS_TOKEN=<YOUR_ACCESS_TOKEN>" > bws-access-token-env`
10. `exit`

Source: [Baeldung Linux](https://www.baeldung.com/linux/systemd-services-environment-variables)

Once the token file exists, create the local `kopia` repository in the root user's home directory, then install the backup scripts and enable their timers. The Backblaze B2 repository must already exist.

```shell
cd ~/dotfiles/unix/os/linux/
sudo ./usr/local/bin/initialise-home-backup.sh "$HOME"
cd arch && make backups
```

The scripts run as root, so they live in `/usr/local/bin`, where only root can edit them. After changing one, run `make backups` again.
