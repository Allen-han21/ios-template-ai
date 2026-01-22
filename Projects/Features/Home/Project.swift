import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.feature(
    name: "Home",
    dependencies: [
        .project(target: "Domain", path: "../../Core/Domain"),
        .project(target: "DesignSystem", path: "../../DesignSystem")
    ]
)
