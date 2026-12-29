# a-786: themed desktop for Arch Linux + i3

One menu, one theme applied to everything, wallpapers, smooth window animations.
Official Arch packages only.

**Status: beta. Not yet tested on real Arch hardware.**

## Install
Start from Arch with a normal user that can use `sudo`, and a working internet connection.

    sudo pacman -S --needed git
    git clone https://github.com/max-20-starting-4/a-786.git
    cd a-786
    ./install.sh

Then restart. Your old settings are moved to `~/.local/state/a-786/backup/`.

Options: `--all-wallpapers` downloads every built-in wallpaper now (about 330 MB of
downloads at most); `--nvidia` installs the NVIDIA driver (GTX 16xx / RTX or newer).

To remove it and get your old settings back: `~/.local/share/a-786/app/uninstall.sh`

## Shortcuts
`Super` is the Windows key. `Super + K` shows the full list.

| Keys | Action |
| --- | --- |
| Super + Space | Main menu |
| Super + Alt + Space | Apps |
| Super + Return | Terminal |
| Super + Shift + Return | Browser |
| Super + Shift + F | Files |
| Super + W | Close window |
| Super + Ctrl + T | Themes |
| Super + Ctrl + Space | Wallpapers |
| Super + Escape | Lock, suspend, restart, shut down |

Your own settings go in `~/.config/i3/user.conf`. Updates never overwrite it.
Your own wallpapers go in `~/.config/a-786/backgrounds/<theme>/`.

## Community themes
Main menu > Style > Community themes. Only colours and pictures are installed, never code.
From a terminal:

    a-786-theme install <name or https address>
    a-786-theme remove <name>
    a-786-theme test-community --limit 20     # leave out --limit to test them all

## Limits
- Video wallpapers are not played.
- Theme extras made for other desktops (bar layouts, window frames, their fonts) are ignored.
- Web pages and the browser toolbar follow light or dark, not the exact colours.

## Tests
    python3 tests/test_themes.py

## Known problems
- Theme and wallpaper menus still need work.
- It can lag or stop working in VirtualBox.
