# Recordist for Homebrew

Recordist records and transcribes your calls on your own Mac and writes the notes. No bot joins the call.

```sh
brew install --cask recordist-app/tap/recordist
```

That is the whole install. The first time you open Recordist, macOS asks for Microphone and for Screen & System Audio
Recording. The [permissions page](https://recordist.app/help/permissions-macos) explains both.

## What you get

The same signed, notarised disk image as [recordist.app/download](https://recordist.app/download). It is signed with
our Apple Developer ID (Team ID JNC57WQK69) and notarised by Apple. The cask pins its version and SHA-256, so
Homebrew checks the file before it installs anything.

Recordist needs a Mac with Apple silicon and macOS 14.6 or later.

Free to record, transcribe and search; Pro writes up every call. [See the plans](https://recordist.app/pricing).

## Updates

Recordist updates itself, so `brew upgrade` leaves it alone. To move Homebrew's record to the newest version as well:

```sh
brew upgrade --cask --greedy recordist
```

## Removing it

```sh
brew uninstall --cask recordist
```

This removes the app and keeps your recordings and notes. `brew uninstall --zap --cask recordist` also moves the app's
data folder, preferences and caches to the Trash. Notes you exported to a folder of your own are never touched.

## Questions

Write to [hello@recordist.app](mailto:hello@recordist.app). A person answers.
