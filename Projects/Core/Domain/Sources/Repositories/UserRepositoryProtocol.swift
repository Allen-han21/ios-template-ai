import Foundation

/// Protocol defining user data operations
/// - Important: Implementations should be in the Data layer
public protocol UserRepositoryProtocol {
    func fetchCurrentUser() async throws -> User
    func fetchUsers() async throws -> [User]
}
