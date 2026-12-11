# MonetKitAds

Google rewarded ads whose rewards the MonetKit backend verifies and grants, from
campaigns set up in the MonetKit Portal. An add-on to the
[MonetKit iOS SDK](https://github.com/supremetech/monetkit-ios-sdk-public).

It lives in its own package because it is the one part of MonetKit that needs
another vendor's SDK: apps that do not show ads add only the core package and
never resolve Google Mobile Ads.

## Requirements

- iOS 16+, Xcode 26.
- Google Mobile Ads 13. SwiftPM resolves it for your app, from the version this
  release was built against up to the next major.
- Your AdMob app ID in `Info.plist` under `GADApplicationIdentifier`, as Google
  requires.

## Installation

Add **both** packages with the same rule, **Up to Next Major Version**. You do
not keep the two in step yourself: each `MonetKitAds` release requires the
MonetKit release with the same number, so SwiftPM always resolves a matching pair.

Until 1.2.0 ships, the only release is a beta: pin it with `exact:` on both
packages. A range from a stable version, such as `from: "1.2.0"`, never picks a
pre-release.

### Xcode

1. **File → Add Package Dependencies…**
2. Add `https://github.com/supremetech/monetkit-ios-sdk-public.git`, product `MonetKit`.
3. Add `https://github.com/supremetech/monetkit-ios-ads-public.git`, product `MonetKitAds`, with the same
   version rule (Up to Next Major Version from `1.2.0`).

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/supremetech/monetkit-ios-sdk-public.git", from: "1.2.0"),
    .package(url: "https://github.com/supremetech/monetkit-ios-ads-public.git", from: "1.2.0")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "MonetKit", package: "monetkit-ios-sdk-public"),
            .product(name: "MonetKitAds", package: "monetkit-ios-ads-public")
        ]
    )
]
```

## Usage

```swift
import GoogleMobileAds
import MonetKit
import MonetKitAds

// Load ahead of time if you like. Ad Manager: pass AdManagerRequest()
// and network: .googleAdManager below.
let ad = try await RewardedAd.loadAndTrack(withAdUnitID: "ca-app-pub-…/…", request: Request())

// When the user taps "Watch". Every call opens a new session on the backend,
// so keep the button disabled while one is running. If this throws, do not
// show the ad.
let rewardAd = try await ad.openRewardSession(
    network: .adMob,
    item: AdRewardItem(key: "ep_5", type: "episode")
)

let outcome = try await rewardAd.present(
    from: viewController,
    onRewardVerificationStarted: { /* show "confirming…" */ }
)

if case .rewardEarned(.granted(_, let unlockToken, _)) = outcome {
    // Unlock only on a granted result.
}
```

Configure MonetKit first, as the core package's README shows.

## Privacy

`MonetKitAds` ships a `PrivacyInfo.xcprivacy` declaring the user ID it attaches to
each rewarded ad, for app functionality. Google Mobile Ads ships its own.

## Documentation

- **[Rewarded ads guide](https://docs.monetkit.com/docs/sdk/ios/rewarded-ads/)**
