# omarchy-update-everything

An [Omarchy](https://omarchy.org) shell plugin that updates everything on your PC from one button on the bar. If you want, it also does it by itself after each boot.

It adds itself to `omarchy update`, so the command, Omarchy's menu and the button all update the same things:

- Omarchy, the system packages, the AUR and mise tools, as `omarchy update` always did
- Flatpaks, if you have Flatpak
- Protons, if you have [ProtonPlus](https://github.com/Vysp3r/ProtonPlus)
- the plugins on your bar that came from a repository, this one included. One you changed yourself stays as it is
- your own steps, if you add any

It also tells you when there is new firmware for your PC, if you have [fwupd](https://fwupd.org) (`omarchy pkg add fwupd`). It never installs it by itself: that needs a restart, and the PC can't lose power in the middle.

The button takes the place of Omarchy's own. Clicking it shows what is new and asks before it starts. You can close the window once it starts and the update goes on.

If something fails, it tries again after an hour. Most problems are gone by then: packages that were still being published, or no internet. You get a notification only if the PC has to restart, if there is new firmware, or if the same thing fails 24 times in a row.

## Install

```sh
omarchy plugin add https://github.com/davidbasilefilho/omarchy-update-everything --enable
```

The button shows up when there are updates. The first time you use it, it asks for your password to install a system service, and asks if the PC should also update after each boot.

## After each boot

It starts off. To turn it on or off:

```sh
update-everything boot on
update-everything boot off
```

It starts a minute after boot, once you are logged in, at low priority so it stays out of your way. The logs are in `/var/log/update-everything/`.

`update-everything` alone opens the same screen as the button.

## Your own steps

Put a script in `~/.config/update-everything/steps.d/` and make it executable. It runs as you, after the system packages, and its file name is what shows on the screen. If it ends with an error, the update says so.

## Remove

To go back to Omarchy's button and keep the update after boot:

```sh
omarchy plugin disable davidbasilefilho.update-everything
```

To remove everything:

```sh
sudo /usr/local/lib/update-everything/uninstall
omarchy plugin remove davidbasilefilho.update-everything
rm ~/.config/omarchy/hooks/post-update.d/update-everything
```

## Good to know

- `omarchy update` uses `sudo` in several places. So it can run with nobody there to type a password, the service lets the update, and no other program of yours, use `sudo` without one while that part runs, and takes it back right after. After a power cut, the next boot takes it back.
- Before it updates, it checks that the packages fit together, and waits when a repository has published only part of an update. Nothing is installed halfway.
- The service runs a copy of the scripts that only root can change. When the plugin gets a new version, the next click on the button replaces that copy.
- To find updates, the button checks when Omarchy's button would: when the bar starts and every 6 hours.
- It is in English and Brazilian Portuguese, and follows the language you chose in Omarchy. To add yours, copy `system/i18n/en.json` to a file with its code.

## Development

You need `jq` and Qt 6 (`qt6-declarative`). [mise](https://mise.jdx.dev) installs the other tools and [hk](https://hk.jdx.dev) runs them before each commit.

```sh
mise install
mise run hooks
```

`mise run lint` and `fmt` run each step on its own.

## License

[Apache 2.0](LICENSE). The button and the check for updates come from Omarchy, under the [MIT license](NOTICE).
