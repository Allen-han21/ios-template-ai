import Foundation

/// Use case for fetching user data
/// - Usage: `let user = try await useCase.execute()`
public final class FetchUserUseCase {
    private let repository: UserRepositoryProtocol

    public init(repository: UserRepositoryProtocol) {
        self.repository = repository
    }

    public func execute() async throws -> User {
        try await repository.fetchCurrentUser()
    }
}
