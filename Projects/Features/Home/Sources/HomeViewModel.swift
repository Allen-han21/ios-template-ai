import Foundation
import Domain

/// ViewModel for HomeView
/// - Note: Manages home screen state and business logic
@MainActor
public final class HomeViewModel: ObservableObject {
    @Published public private(set) var user: User?
    @Published public private(set) var isLoading = false
    @Published public private(set) var error: String?

    private let fetchUserUseCase: FetchUserUseCase

    public init(fetchUserUseCase: FetchUserUseCase) {
        self.fetchUserUseCase = fetchUserUseCase
    }

    public func loadUser() async {
        isLoading = true
        error = nil

        do {
            user = try await fetchUserUseCase.execute()
        } catch {
            self.error = error.localizedDescription
        }

        isLoading = false
    }
}
