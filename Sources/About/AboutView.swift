// Copyright © 2026 Dr. Stefan Lahme. All rights reserved.

import SwiftUI

public struct AboutView<Content: View>: View {
    @ViewBuilder private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                content
            }
            .padding(24)
        }
    }
}
