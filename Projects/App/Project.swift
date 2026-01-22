import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "App",
    targets: [
        .target(
            name: "iOSTemplateAI",
            destinations: .iOS,
            product: .app,
            bundleId: "com.allen.ios-template-ai",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": [:]
            ]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "Home", path: "../Features/Home"),
                .project(target: "Domain", path: "../Core/Domain"),
                .project(target: "Data", path: "../Core/Data"),
                .project(target: "DesignSystem", path: "../DesignSystem")
            ]
        )
    ]
)
