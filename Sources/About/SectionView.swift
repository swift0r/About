// Copyright © 2026 Dr. Stefan Lahme. All rights reserved.

import SwiftUI

public struct SectionView<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    public init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title.uppercased())
                .font(.caption.bold())
                .foregroundStyle(.tertiary)
                .kerning(1.2)

            content
        }
    }
}
