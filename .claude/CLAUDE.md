# iOS Template AI - Claude Code 협업 가이드

## 프로젝트 개요

SwiftUI + Clean Architecture + Tuist 기반 iOS 프로젝트 템플릿입니다.
AI(Claude Code)와 효율적인 협업을 위해 설계되었습니다.

## 프로젝트 구조

```
Projects/
├── App/                    # 앱 진입점, DI 설정
├── Features/               # 화면별 기능 모듈
│   └── {FeatureName}/
│       ├── Sources/
│       │   ├── {Feature}View.swift
│       │   └── {Feature}ViewModel.swift
│       └── Tests/
├── Core/
│   ├── Domain/             # 비즈니스 로직 (UseCase, Entity)
│   │   └── Sources/
│   │       ├── Entities/
│   │       ├── UseCases/
│   │       └── Repositories/  (Protocol만)
│   ├── Data/               # 데이터 레이어 (Repository 구현)
│   │   └── Sources/
│   │       ├── Repositories/
│   │       └── Network/
│   └── Common/             # 공통 유틸리티
└── DesignSystem/           # 재사용 UI 컴포넌트
```

## 새 기능 추가 방법

### 1. Feature 모듈 생성
```bash
mkdir -p Projects/Features/{FeatureName}/Sources
mkdir -p Projects/Features/{FeatureName}/Tests
```

### 2. Project.swift 생성
```swift
// Projects/Features/{FeatureName}/Project.swift
import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.feature(
    name: "{FeatureName}",
    dependencies: [
        .project(target: "Domain", path: "../../Core/Domain"),
        .project(target: "DesignSystem", path: "../../DesignSystem")
    ]
)
```

### 3. Workspace.swift에 추가
```swift
projects: [
    // ... existing
    "Projects/Features/{FeatureName}"
]
```

### 4. View/ViewModel 생성
- `{Feature}View.swift` - SwiftUI View
- `{Feature}ViewModel.swift` - ObservableObject

### 5. 필요시 Domain/Data 레이어 추가
- Entity: `Core/Domain/Sources/Entities/`
- UseCase: `Core/Domain/Sources/UseCases/`
- Repository Protocol: `Core/Domain/Sources/Repositories/`
- Repository Impl: `Core/Data/Sources/Repositories/`

## 네이밍 컨벤션

| 타입 | 패턴 | 예시 |
|------|------|------|
| View | `{Feature}View` | `HomeView`, `ProfileView` |
| ViewModel | `{Feature}ViewModel` | `HomeViewModel` |
| Entity | `{Name}` | `User`, `Product` |
| UseCase | `{Action}{Entity}UseCase` | `FetchUserUseCase` |
| Repository Protocol | `{Entity}RepositoryProtocol` | `UserRepositoryProtocol` |
| Repository Impl | `{Entity}Repository` | `UserRepository` |

## 자주 사용하는 명령어

```bash
# 프로젝트 생성
tuist generate

# 의존성 그래프 확인
tuist graph

# 클린 빌드
tuist clean && tuist generate
```

## 코드 스타일

- SwiftUI View는 body를 간결하게, 복잡한 로직은 별도 함수로
- ViewModel은 @MainActor, @Published 사용
- 비동기 작업은 async/await 사용
- 에러 처리는 do-catch 또는 Result 타입

## 테스트 가이드

- UseCase 테스트: Mock Repository 주입
- ViewModel 테스트: Mock UseCase 주입
- View 테스트: Preview + Snapshot (선택)
