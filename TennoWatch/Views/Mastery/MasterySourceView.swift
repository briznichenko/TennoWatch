//
//  MasterySourceView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/13/26.
//

import SwiftUI

struct MasterySourceView: View {
    enum NodeDetailStyle {
        case none, missionType, full
    }

    // MARK: - Object Properties
    let viewModel: MasterySourceViewModel
    private let nodeDetailStyle: NodeDetailStyle

    init(viewModel: MasterySourceViewModel, nodeDetailStyle: NodeDetailStyle = .none) {
        self.viewModel = viewModel
        self.nodeDetailStyle = nodeDetailStyle
    }

    // MARK: - Computed Properties
    private var nodeSubtitle: String? {
        switch nodeDetailStyle {
        case .none: nil
        case .missionType: viewModel.missionType ?? viewModel.nodeDetails
        case .full: viewModel.nodeDetails
        }
    }
    private var textColor: Color {
        viewModel.isDimmed ? .labelSecondary : .labelPrimary
    }

    private var iconStyle: Color {
        viewModel.state == .mastered ? .masteredIcon : .unmasteredIcon
    }

    // MARK: - Body
    var body: some View {
        HStack(spacing: ListLayout.iconSpacing) {
            Image(systemName: viewModel.iconName)
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(iconStyle)
                .imageScale(.large)
            VStack(alignment: .leading, spacing: ListLayout.compactDetailSpacing) {
                Text(viewModel.name)
                    .foregroundStyle(textColor)
                if let subtitle = nodeSubtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(Color.labelSecondary)
                }
                Text(viewModel.detailText)
                    .font(.caption)
                    .foregroundStyle(Color.labelSecondary)
            }
            Spacer()
        }
        .frame(minHeight: ListLayout.minimumRowHeight)
    }
}
