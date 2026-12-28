<p align="center"><img src="assets/icons/bleedzer.svg" width="112" alt=""></p>

<h1 align="center">Bleedzer</h1>

<p align="center">An unofficial Deezer player for Linux, written in <a href="https://github.com/anomalyco/blood">Blood</a>.</p>

> [!WARNING]
> Bleedzer is not affiliated with or endorsed by Deezer. It relies on private interfaces, which may go against Deezer's terms of use and can stop working at any time. Use it at your own risk.

## Features

- Search, explore, Flow, mixes, podcasts and live radio
- Your favorites and playlists, with editing
- Synced lyrics and a queue you can reorder
- Media keys, notifications and a tray icon
- Light and dark themes, in English and Spanish

Whole songs need a Deezer account, within the limits of its plan. Without one you get 30-second previews. There are no downloads.

## Install

You need x86-64 Linux from about 2024 or later, with a Vulkan driver.

1. Install the libraries:

   ```sh
   # Debian, Ubuntu
   sudo apt install libmpv2 libcurl4 libxcb-randr0 libsecret-tools xdg-utils libvulkan1
   # Fedora
   sudo dnf install mpv-libs libsecret xdg-utils vulkan-loader
   # openSUSE
   sudo zypper install libmpv2 secret-tool xdg-utils libvulkan1
   # Arch
   sudo pacman -S --needed mpv libsecret xdg-utils vulkan-icd-loader
   ```

2. Download `bleedzer-linux-x86_64.tar.gz` from the [latest release](../../releases/latest), then:

   ```sh
   tar -xzf bleedzer-linux-x86_64.tar.gz
   cd bleedzer-linux-x86_64
   tools/install.sh
   ```

To update, repeat step 2. To uninstall, run `tools/install.sh --remove`.

## Keyboard shortcuts

| Key | Action |
| --- | --- |
| `Space` | Play or pause |
| `←` / `→` | Back or forward 5 seconds |
| `Ctrl` + `←` / `→` | Previous or next song |
| `Ctrl` + `↑` / `↓` | Volume |
| `M` / `S` / `R` | Mute / shuffle / repeat |
| `L` / `Q` | Lyrics / queue |
| `Ctrl` + `K` | Search |
| `Ctrl` + `,` | Settings |
| `Ctrl` + `+` / `-` / `0` | Interface size |

## Privacy

You sign in on Deezer's page, in your browser, and the session is kept in your system keyring. There are no analytics, but Deezer is told what you play, as in its own player.

## Build

You need Blood 0.0.25 in `~/.blood`, clang 19 or later, and the libraries listed in [the build workflow](.github/workflows/build.yml).

```sh
sudo tools/setup.sh    # once: installs wgpu-native in /usr/local
. ./env.sh
blood pkg fetch
blood test
tools/install.sh
```

## License

[MIT](LICENSE). The [Inter](https://github.com/rsms/inter) typeface is under the [SIL Open Font License](assets/fonts/LICENSE.txt).
