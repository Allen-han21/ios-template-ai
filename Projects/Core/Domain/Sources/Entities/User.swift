import Foundation

/// User entity representing a user in the system
/// - Note: Domain entities should be pure Swift structs without external dependencies
public struct User: Identifiable, Equatable {
    public let id: String
    public let name: String
    public let email: String

    public init(id: String, name: String, email: String) {
        self.id = id
        self.name = name
        self.email = email
    }
}
