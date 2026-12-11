// Published to the release repository by scripts/release.sh. Do not edit there.
//
// Intentionally empty. A binary target cannot declare dependencies, so the
// MonetKitAds xcframework cannot say that it needs GoogleMobileAds. This source
// target exists only to carry that dependency: the MonetKitAds product lists it
// next to the binary, and SwiftPM brings Google in through it. Google wraps its
// own binary the same way (GoogleMobileAdsTarget).
