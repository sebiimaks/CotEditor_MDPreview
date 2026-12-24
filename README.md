# CotEditor

CotEditor is a lightweight plain text editor designed for macOS. The project aims to provide a general plain text editor for everyone with an intuitive macOS-native user interface.

This fork adds an optional native Markdown preview while retaining the CotEditor application name and its existing plain-text editing behavior.

- __Requirement__: macOS Tahoe 26 or later
- __Website__: <https://coteditor.com>
- __Mac App Store__: <https://apps.apple.com/app/coteditor/id1024640650>
- __Languages__:
    English,
    Simplified Chinese,
    Traditional Chinese,
    Chinese (Hong Kong),
    Czech,
    Dutch,
    English (UK),
    French,
    German,
    Hindi,
    Hungarian,
    Italian,
    Japanese,
    Korean,
    Polish,
    Portuguese,
    Russian,
    Spanish,
    Turkish,
    and Ukrainian

![screenshot](screenshot@2x.png)



## Fork Change Log

<details>
<summary>CotEditor 7.3.0-beta.3 compatibility</summary>

The Markdown preview now uses CotEditor’s new text document model. Opening a Markdown file or switching files in a folder immediately updates the preview button beside the syntax selector. The preview stays separate from the editor splits so toggling it preserves the active editor and the split controls in the status bar.

Opening a file from Finder that is already open in a folder window now selects it in that window. This keeps the editor and its preview controls together. Other [upstream changes](CHANGELOG.md) include EditorConfig support and Git change indicators.

When upgrading from a build earlier than 844, CotEditor resets the document toolbar layout to accommodate the updated controls.

</details>

<details>
<summary>Native Markdown preview</summary>

When Markdown is selected in the syntax menu, a preview toggle appears to the left of the selector. Enabling it opens a side-by-side, selectable, read-only preview that updates as the document is edited. Selecting another syntax hides both the toggle and the preview.

The preview uses native AppKit and TextKit components so the feature remains compatible with CotEditor’s sandbox without outbound-network access. Raw HTML remains inert, remote images are represented by their alternative text, and supported HTTP and HTTPS links remain clickable. To bound parsing latency and memory use, preview rendering is unavailable for documents larger than 128 KB.

</details>



## Design Philosophy

CotEditor is built with a clear focus on being a truly __macOS-native__ text editor.
Its design emphasizes the following principles:

- __Behave as a first-class macOS application.__
  CotEditor adopts system-native UI components, conventions, and behaviors so that it feels instantly familiar to macOS users. Rather than asserting its own personality, CotEditor aims to blend naturally into the macOS experience as one of its native apps. Features that deviate from standard macOS behavior may be rejected, even if they’re common in other editors.

- __Be accessible and comfortable for both beginners and advanced users.__
  CotEditor aims to stay simple enough for casual use while providing the precision and control expected by experienced editors and developers.

- __Less is more.__
  CotEditor avoids unnecessary complexity, as minor options accumulate and ultimately place unnecessary decision-making burdens on users.

- __Handle a wide range of plain text formats accurately.__
  From everyday notes to niche or legacy formats, CotEditor prioritizes correct text handling, encoding support, and predictable editing behavior.

- __Respect a diverse user base through localization and accessibility.__
  Whenever possible, CotEditor integrates macOS features for localization, accessibility, and user customization to serve a global audience.

These principles guide the project’s long-term direction and day-to-day development decisions,
and they also help determine which feature requests align with CotEditor’s macOS-native identity.



## Supported macOS Versions

CotEditor supports the latest two major macOS releases.

This policy has been in place for many years and is not evaluated on a per-release basis. It allows the project to adopt new macOS technologies in a timely manner while maintaining the quality and stability of supported releases. Supporting more macOS versions would significantly increase the testing and maintenance burden, making it harder to deliver both new features and reliable updates.

If you're using an older macOS release that is no longer supported by the current version of CotEditor, please use the latest compatible version available from the [Archives](https://coteditor.com/archives). It is also the most stable version for your system, as it includes the final updates and fixes for that macOS release.



## Source Code

CotEditor is a purely macOS native application written in Swift. It adheres to Cocoa's document-based application architecture and respects the power of `NSTextView` and related text system APIs.


### Development Environment

- macOS 27
- Xcode 27.3
- Sandbox and hardened runtime enabled



## Contribution

CotEditor has its own contributing guidelines. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before creating an issue or submitting a pull request.



## How to Build

### Build for ad‑hoc usage

For those people who just want to build and play with CotEditor locally.

1. Open `CotEditor.xcodeproj` in Xcode.
1. Switch to ad-hoc build mode:
    1. Open `Configurations/CodeSigning.xcconfig`.
    1. Uncomment `#include "CodeSigning-AdHoc.xcconfig"`.
1. Build the “CotEditor” scheme.


### Build for distribution

1. Open `CotEditor.xcodeproj` in Xcode.
1. Build the “CotEditor” scheme.



## License

© 2005-2009 nakamuxu,
© 2011, 2014 usami-k,
© 2013-2026 1024jp.

The source code is licensed under the terms of the __Apache License, Version 2.0__. Image resources are licensed under the [__Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International License__](https://creativecommons.org/licenses/by-nc-nd/4.0/). See [LICENSE](LICENSE) for details.
