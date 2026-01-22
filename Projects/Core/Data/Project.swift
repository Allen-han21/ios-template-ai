import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.core(
    name: "Data",
    dependencies: [
        .project(target: "Domain", path: "../Domain")
    ]
)
