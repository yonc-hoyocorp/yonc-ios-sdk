# YOnC SDK for iOS — Swift package

The YOnC iOS SDK as a Swift package you add by URL. Every tag is an SDK release (`0.7.0`, …); a published tag is
never changed. The integration guide and a runnable sample app are at
https://github.com/yonc-hoyocorp/yonc-ios.

## Requirements

- The SDK **runs on iOS 26.0+**, arm64 devices. It links into apps whose minimum is iOS 15.0: call it behind
  `if #available(iOS 26.0, *)`. Simulators work on Apple-silicon Macs.
- Xcode 26+.
- Credentials for the YOnC artifact server, issued by YOnC.

## 1. Credentials

The package's two binary XCFrameworks are downloaded from the YOnC artifact server, which asks for the credentials
YOnC issued. Put them in `~/.netrc` on every Mac that builds the app, developer machines and CI alike:

```
machine ymm.jfrog.io login <user> password <token>
```

```
chmod 600 ~/.netrc
```

SwiftPM checks every download against the checksum in `Package.swift`.

## 2. Add the package

**In an Xcode app project:** File → Add Package Dependencies…, enter
`https://github.com/yonc-hoyocorp/yonc-ios-sdk`, set the dependency rule to *Exact Version* `0.7.0`, and add the
`Yonc` library to your app target.

**In a Swift package:**

```swift
dependencies: [
    .package(url: "https://github.com/yonc-hoyocorp/yonc-ios-sdk", exact: "0.7.0")
],
targets: [
    .target(name: "MyApp", dependencies: [.product(name: "Yonc", package: "yonc-ios-sdk")])
]
```

Pin the version exactly. For a 0.x version SwiftPM reads `from:` as "anything below 1.0", so a fresh resolve would
pick up a later release that can break your build; raise the pin deliberately.

- Do **not** add your own dependency on `google-ai-edge/LiteRT-LM`: the SDK pins a verified version and links it; a
  second copy duplicates native symbols.
- The same releases are published in the YOnC Swift package registry as `yonc.sdk`. Use one of the two in an app,
  not both.

## 3. Use

```swift
import Yonc

let sdk = Yonc.create(name: "MyApp", version: "1.0")
```

Everything else — models, Turbo Mode, attestation, on-device chat, the Info.plist key and the entitlements — is in
the sample's README.
