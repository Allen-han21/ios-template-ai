import SwiftUI
import Home
import Domain
import Data

@main
struct iOSTemplateAIApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: makeHomeViewModel())
        }
    }

    // MARK: - Dependency Injection

    private func makeHomeViewModel() -> HomeViewModel {
        let repository = UserRepository()
        let useCase = FetchUserUseCase(repository: repository)
        return HomeViewModel(fetchUserUseCase: useCase)
    }
}
