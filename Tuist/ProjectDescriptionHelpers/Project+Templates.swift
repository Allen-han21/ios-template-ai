import ProjectDescription

public extension Project {
    static func feature(
        name: String,
        dependencies: [TargetDependency] = []
    ) -> Project {
        Project(
            name: name,
            targets: [
                .target(
                    name: name,
                    destinations: .iOS,
                    product: .framework,
                    bundleId: "com.allen.ios-template-ai.\(name.lowercased())",
                    deploymentTargets: .iOS("17.0"),
                    sources: ["Sources/**"],
                    dependencies: dependencies
                ),
                .target(
                    name: "\(name)Tests",
                    destinations: .iOS,
                    product: .unitTests,
                    bundleId: "com.allen.ios-template-ai.\(name.lowercased()).tests",
                    deploymentTargets: .iOS("17.0"),
                    sources: ["Tests/**"],
                    dependencies: [.target(name: name)]
                )
            ]
        )
    }

    static func core(
        name: String,
        dependencies: [TargetDependency] = []
    ) -> Project {
        Project(
            name: name,
            targets: [
                .target(
                    name: name,
                    destinations: .iOS,
                    product: .framework,
                    bundleId: "com.allen.ios-template-ai.core.\(name.lowercased())",
                    deploymentTargets: .iOS("17.0"),
                    sources: ["Sources/**"],
                    dependencies: dependencies
                )
            ]
        )
    }
}
