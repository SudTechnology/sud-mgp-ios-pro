[English](README_en.md)

# SudGIP Pro

Swift Package Manager 提供 `SudGIP-pro` 和 `SudGIPWrapper-pro`，支持 iOS 11.0 及以上。

## Xcode 接入

1. 选择 **File > Add Package Dependencies…**，输入 `https://github.com/SudTechnology/sud-mgp-ios-pro.git`。
2. 将 **Dependency Rule** 设为 **Exact Version**，输入 `1.6.10`。
3. 只使用 SDK 时，把 `SudGIP-pro` 加到 App target。需要 Wrapper 时，选择 `SudGIPWrapper-pro`，它会自动引入 Pro SDK 和 `MJExtension`。

Swift 项目分别使用 `import SudGIP` 和 `import SudGIPWrapper`。Objective-C 项目分别使用 `@import SudGIP;` 和 `@import SudGIPWrapper;`。

标准版和 Pro 共用 `SudGIP` 模块名，同一个 App target 选择一套。迁移时请先移除原有的 SDK 和 Wrapper 依赖，避免重复链接。

## 支持的架构

- iOS 真机支持 `arm64`。
- iOS 模拟器支持 `x86_64`。在 Apple 芯片 Mac 上使用支持 Rosetta 的 Xcode 模拟器运行环境。

此包使用 `SudGIP-iOS-1.6.10.1457-pro.zip`。Wrapper 源码通过 Git 子模块固定到 [SudMGPWrapper 1.6.6](https://github.com/SudTechnology/SudMGPWrapper/tree/1.6.6)。

若要克隆仓库进行本地开发，请用 `git clone --recurse-submodules https://github.com/SudTechnology/sud-mgp-ios-pro.git`。已有克隆可在仓库根目录执行 `git submodule update --init --recursive`。
