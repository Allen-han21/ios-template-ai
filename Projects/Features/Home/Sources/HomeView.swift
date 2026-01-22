import SwiftUI
import Domain

/// Main home screen view
public struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel

    public init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    public var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let user = viewModel.user {
                    VStack(spacing: 16) {
                        Text("Welcome, \(user.name)!")
                            .font(.title)
                        Text(user.email)
                            .foregroundStyle(.secondary)
                    }
                } else if let error = viewModel.error {
                    Text(error)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Home")
        }
        .task {
            await viewModel.loadUser()
        }
    }
}
