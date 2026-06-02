// Copyright © 2026 Dr. Stefan Lahme. All rights reserved.

import SwiftUI

public struct LicenseRow: View {
    let name: String
    let version: String
    let owner: String

    public init(name: String, version: String, owner: String) {
        self.name = name
        self.version = version
        self.owner = owner
    }

    public var body: some View {
        Link(destination: URL(string: "https://github.com/\(owner)/\(name)")!) {
            HStack(alignment: .firstTextBaseline) {
                Text(name)
                    .font(.system(.footnote, design: .monospaced))
                Spacer()
                Text(version)
                    .font(.system(.footnote, design: .monospaced))
                    .foregroundStyle(.tertiary)
            }
        }
    }
}
