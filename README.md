# About

A reusable SwiftUI package for building an "About" screen in iOS and macOS apps — with sections for app info, developer links, open-source acknowledgements, and a version footer. Provides composable views that can be freely combined to match your app's content.

## Requirements

- iOS 17+
- macOS 14+
- Swift 6

## Installation

Add the package via Swift Package Manager in `Package.swift`:

```swift
.package(url: "https://github.com/swift0r/About", from: "1.0.0"),
```

Then add it as a dependency to your target:

```swift
.target(
    name: "MyTarget",
    dependencies: [
        .product(name: "About", package: "About"),
    ]
),
```

## Usage

Use `AboutView` as the top-level container and fill it with `SectionView` blocks. A typical About screen covers the app description, developer info, and open-source acknowledgements:

```swift
import About
import SwiftUI

struct MyAboutView: View {
    var body: some View {
        AboutView {
            SectionView(title: "About this App") {
                Text("*MyApp* lets you do something great.")
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            Divider()

            SectionView(title: "About the Developer") {
                Text("Built by Stefan, an iOS Engineer from Velbert, Germany.")
                    .font(.body)
                    .foregroundStyle(.secondary)

                Link(destination: URL(string: "https://github.com/swift0r")!) {
                    Label("GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                        .font(.body.bold())
                }
            }

            Divider()

            SectionView(title: "Acknowledgements") {
                VStack(alignment: .leading, spacing: 10) {
                    LicenseRow(name: "swift-composable-architecture", version: "1.25.5", owner: "pointfreeco")
                    LicenseRow(name: "swift-dependencies", version: "1.12.0", owner: "pointfreeco")
                }
            }

            Divider()

            HStack {
                Spacer()
                VStack(spacing: 4) {
                    Text("Designed and developed with ❤️")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Text(Bundle.main.versionString)
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
                Spacer()
            }
        }
    }
}
```

### Components

**`AboutView`** — scrollable container that arranges its content vertically with consistent padding and spacing.

**`SectionView`** — groups related content under a styled, uppercased section header.

**`LicenseRow`** — a tappable row that links to a GitHub repository:

```swift
LicenseRow(name: "swift-dependencies", version: "1.12.0", owner: "pointfreeco")
LicenseRow(name: "UserDefaultsClient", version: "1.0.0", owner: "swift0r")
```

**`Bundle.versionString`** — returns a formatted version string from the app's `Info.plist`, e.g. `"Version 1.2 (42)"`.

## License

MIT — see [LICENSE](LICENSE).
