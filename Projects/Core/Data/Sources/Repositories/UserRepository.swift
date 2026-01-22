import Foundation
import Domain

/// Implementation of UserRepositoryProtocol
/// - Note: This is where actual data fetching logic resides
public final class UserRepository: UserRepositoryProtocol {
    public init() {}

    public func fetchCurrentUser() async throws -> User {
        // TODO: Replace with actual API call
        try await Task.sleep(nanoseconds: 500_000_000)
        return User(id: "1", name: "Allen", email: "allen@example.com")
    }

    public func fetchUsers() async throws -> [User] {
        // TODO: Replace with actual API call
        try await Task.sleep(nanoseconds: 500_000_000)
        return [
            User(id: "1", name: "Allen", email: "allen@example.com"),
            User(id: "2", name: "Claude", email: "claude@anthropic.com")
        ]
    }
}
