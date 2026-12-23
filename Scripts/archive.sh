#!/usr/bin/env bash
# Build the iPhone and iPad app and upload it to App Store Connect (TestFlight).
#
#   Scripts/archive.sh            # signed .ipa in RoostrWebsite/app/target/ios/export
#   Scripts/archive.sh --upload   # …upload it to App Store Connect instead
#
# The app is ../RoostrWebsite/app (ROOSTR_APP_DIR overrides) and its scripts/ship-ios.sh does the
# work; what that needs is listed there. The build number is ../build-number: raise it after every
# upload.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
app="${ROOSTR_APP_DIR:-$root/../RoostrWebsite/app}"
exec "$app/scripts/ship-ios.sh" "$(<"$root/build-number")" "$@"
