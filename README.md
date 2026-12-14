# Homebrew tap

Homebrew casks for [NotchFleet](https://notchfleet.app), a macOS app that lets you answer
your T3 Code agents from the MacBook notch.

```sh
brew install --cask kenil-kanani/tap/notchfleet
```

NotchFleet updates itself, so `brew upgrade` leaves it alone. To force Homebrew to move it
to the newest version, run `brew upgrade --cask --greedy notchfleet`.

The cask is updated by NotchFleet's release script. Report problems in the
[NotchFleet repo](https://github.com/kenil-kanani/notchfleet/issues).
