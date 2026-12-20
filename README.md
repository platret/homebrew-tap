# Homebrew tap

The official Homebrew tap for two free, open source Mac apps:

- [Tabbit](https://tabbit.alexplatret.com/): AI autocomplete that runs on your Mac and works in every app.
- [Backstage](https://backstage.alexplatret.com/): a hidden second user on your Mac, for AI.

## Install

```sh
brew tap platret/tap
brew trust platret/tap
brew install --cask tabbit
brew install --cask backstage
```

Homebrew only installs from a tap after you trust it, which is what the second line does. Both apps need macOS 14 Sonoma or later, and Tabbit needs a Mac with Apple silicon.

## Updates

Tabbit updates itself. When a new version is out, the app lets you know and installs it in place, so you do not need to do anything. Backstage updates with `backstage update`.

Because of that, a plain `brew upgrade` leaves both alone. If you would rather update Tabbit through Homebrew, name it:

```sh
brew upgrade --cask tabbit
```

## Uninstall

### Tabbit

```sh
brew uninstall --cask tabbit
```

To also remove your settings, stats and downloaded models:

```sh
brew uninstall --cask --zap tabbit
```

### Backstage

Run Backstage's own uninstall first. It logs the hidden user out and removes its services:

```sh
backstage uninstall
brew uninstall --cask --force backstage
```

To also delete the hidden user's account and its files, use `backstage uninstall --remove-helper`.

## Links

- Tabbit: [website](https://tabbit.alexplatret.com/), [source code and releases](https://github.com/platret/tabbit), [report a problem](https://github.com/platret/tabbit/issues)
- Backstage: [website](https://backstage.alexplatret.com/), [source code and releases](https://github.com/platret/backstage), [report a problem](https://github.com/platret/backstage/issues)

## License

The files in this repository are released under the [MIT License](LICENSE).
