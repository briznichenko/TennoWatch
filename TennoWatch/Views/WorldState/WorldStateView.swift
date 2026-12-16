//
//  WorldStateView.swift
//  TennoWatch
//
//  Created by Andrii Bryzhnychenko on 9/14/26.
//

import SwiftUI

struct WorldStateView: View {
    // MARK: - Object Properties
    @State private var viewModel: WorldStateViewModel

    // MARK: - Init
    init(viewModel: WorldStateViewModel) {
        self.viewModel = viewModel
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.worldState != nil {
                    WorldStateGridView(viewModel: viewModel)
                } else if viewModel.isLoading {
                    Color.bg
                        .ignoresSafeArea()
                        .overlay { LotusLoaderView() }
                } else {
                    ScrollView {
                        ContentUnavailableView {
                            Label(Strings.WorldState.emptyTitle, systemImage: "globe.europe.africa")
                        } description: {
                            Text(Strings.WorldState.emptyMessage)
                        } actions: {
                            Button(Strings.Common.retry) {
                                Task {
                                    await viewModel.fetchWorldState(forceRefresh: true)
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .containerRelativeFrame(.vertical)
                    }
                    .background(Color.bg)
                }
            }
            .navigationTitle(Strings.WorldState.title)
            .handleErrorAlert(with: viewModel.errorManager)
            .task {
                await viewModel.fetchWorldState()
            }
            .platformRefreshable(isDisabled: viewModel.isLoading) {
                await viewModel.fetchWorldState(forceRefresh: true)
            }
        }
    }
}

#Preview {
    WorldStateView(
        viewModel: .init(
            worldStateRepository: DefaultWorldStateRepository(),
            voidTraderNotificationScheduler: DefaultVoidTraderNotificationScheduler(
                notificationService: DefaultNotificationService()
            ),
            errorManager: DefaultErrorManager()
        )
    )
}
