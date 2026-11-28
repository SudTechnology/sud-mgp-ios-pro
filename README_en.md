[简体中文](README.md)

# SudGIP Pro

This Swift package provides `SudGIP-pro` and `SudGIPWrapper-pro` for iOS 11.0 or later.

## Add the package in Xcode

1. Choose **File > Add Package Dependencies…** and enter `https://github.com/SudTechnology/sud-mgp-ios-pro.git`.
2. Set **Dependency Rule** to **Exact Version** and enter `1.6.10`.
3. Add `SudGIP-pro` to your app target to use the SDK directly. Choose `SudGIPWrapper-pro` if you use the wrapper. It includes the Pro SDK and `MJExtension`.

In Swift, use `import SudGIP` for the SDK and `import SudGIPWrapper` for the wrapper. In Objective-C, use `@import SudGIP;` and `@import SudGIPWrapper;`.

The standard and Pro editions share the `SudGIP` module name. Select one edition per app target. When migrating, remove the existing SDK and wrapper dependencies to avoid linking them twice.

## Supported architectures

- iOS devices support `arm64`.
- The iOS Simulator supports `x86_64`. On Apple silicon, use an Xcode simulator runtime that supports Rosetta.

This package uses `SudGIP-iOS-1.6.10.1457-pro.zip`. The wrapper source is pinned to [SudMGPWrapper 1.6.6](https://github.com/SudTechnology/SudMGPWrapper/tree/1.6.6) as a Git submodule.

For local development, use `git clone --recurse-submodules https://github.com/SudTechnology/sud-mgp-ios-pro.git`. In an existing clone, run `git submodule update --init --recursive` from the repository root.
