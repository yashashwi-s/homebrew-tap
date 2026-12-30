# yashashwi-s/tap

[Homebrew](https://brew.sh/) casks for [PureMac](https://puremac.yashashwi.me/)
native macOS apps.

```bash
brew tap yashashwi-s/tap
brew trust yashashwi-s/tap
```

This intentionally trusts the whole `yashashwi-s/tap`. Homebrew tap trust and
macOS Gatekeeper are separate systems: trusting the tap does not notarize an app
or bypass Gatekeeper.

## Casks

| Cask | App | Description |
| --- | --- | --- |
| `arras` | [Arras](https://tryarras.tech/) ([source](https://github.com/yashashwi-s/Arras)) | Desktop photo widgets that keep every picture uncropped (final direct version, 2.6.0) |
| `fadeo` | [Fadeo](https://github.com/yashashwi-s/Fadeo) | Plays, fades, and switches audio based on what you're doing |

## Install

```bash
brew install --cask arras
brew install --cask fadeo
```

Arras is signed with a Developer ID and notarized by Apple, so it opens normally.

Fadeo is ad-hoc signed rather than notarized. Verify that it came from the
official distribution, then try opening it normally. If macOS blocks it, use
**System Settings → Privacy & Security → Open Anyway**, or right-click the app in
Applications, choose **Open**, and confirm once.

If those options are unavailable and you trust the official build, removing the
quarantine attribute is an explicit fallback:

```bash
xattr -dr com.apple.quarantine "/Applications/Fadeo.app"
```

## Notes

- **Arras 2.6.0 is the final version here.** It keeps working and runs on Apple
  Silicon and Intel Macs with macOS 14 or later. New versions come only from the
  [Mac App Store](https://apps.apple.com/app/id6824271927?pt=129614402&ct=homebrew&mt=12),
  where Arras is free. **Move to App Store…** in the menu bar icon copies your widgets across.
- **Older Arras versions update themselves to 2.6.0.** The cask sets `auto_updates true`,
  so `brew upgrade` leaves Arras alone unless you pass `--greedy`.
- `photo-widget-osx` was renamed to `arras`. `cask_renames.json` migrates existing
  installs on the next `brew upgrade`. If the old `Photo Widget OSX.app` was already
  deleted by hand, that migration cannot uninstall what is not there — run
  `brew install --cask --force arras` once to move past it.

## Removing an app and its data

```bash
brew uninstall --cask --zap arras
```

`--zap` also deletes `~/Library/Application Support/PhotoWidget`, which is where Arras
stores every widget and its photos. Without it, reinstalling restores your layout.
