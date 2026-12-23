# Roostr iOS

Ships the iPhone and iPad app. The app itself is `app/` in the sibling
`RoostrWebsite` repository, the same Rust app as the Mac's and
roostr.space, built with `nsh`. There is no Xcode project: this repository
holds only the build number and the command that ships it.

```
build-number         the next build; raise it after every upload
Scripts/archive.sh   runs ../RoostrWebsite/app/scripts/ship-ios.sh with it
```

## TestFlight / App Store

```sh
# once: Xcode > Settings > Accounts > sign in with the developer Apple ID
Scripts/archive.sh             # signed .ipa in ../RoostrWebsite/app/target/ios/export
Scripts/archive.sh --upload    # build, sign and upload to App Store Connect
```

`ship-ios.sh` lists what it needs. The bundle id is `app.roostr.Roostr`
under team 58GKGS43UM and the version is set in `ship-ios.sh`; the rest of
`Info.plist`, the icon and the privacy manifest come from
`app/crates/roostr/nsh.json`. Export compliance is answered per build in App
Store Connect (NIP-44 is standard encryption: "uses encryption / standard
algorithms").

A number App Store Connect already has does not fail: Xcode raises it to the
next free one while it exports, so look at the build it shows, and set
`build-number` past it.

## Where the app keeps things

The same places as every Roostr for iPhone before it
(`RoostrWebsite/gpui/crates/roostr-phone`):

- Identity: Keychain generic password `app.roostr.identity` / `nostr-secret`
  (the 32 secret bytes), this-device-only, readable after first unlock.
- Space keys: Keychain `app.roostr.space-keys` / `channel-keys` (the key
  file's JSON).
- Relay list: `UserDefaults["roostr-relays"]`.
- Change store: `Application Support/Roostr/roostr.sqlite`, with `local.json`
  beside it.
