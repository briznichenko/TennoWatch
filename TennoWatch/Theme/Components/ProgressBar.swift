//
//  ProgressBar.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/11/26.
//

import SwiftUI

struct ProgressBar: View {
    // MARK: - Object Properties
    let value: Double
    var tint: Color = .accent
    var trackColor: Color = .divider
    var height: CGFloat = Layout.height

    // MARK: - Body
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule().fill(trackColor)
                Capsule()
                    .fill(tint)
                    .frame(width: geometry.size.width * value.clamped(to: 0...1))
            }
        }
        .frame(height: height)
    }
}

private extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        min(max(self, range.lowerBound), range.upperBound)
    }
}

private struct Layout {
    static let height: CGFloat = 4
}

#Preview {
    ProgressBar(value: 0.58)
        .padding()
}
