# iOS Template AI

[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![iOS](https://img.shields.io/badge/iOS-17.0+-blue.svg)](https://developer.apple.com/ios/)
[![Tuist](https://img.shields.io/badge/Tuist-4.0+-purple.svg)](https://tuist.io)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **AI-friendly iOS project template** designed for seamless collaboration with Claude Code and other AI assistants.

## Features

- **SwiftUI** - Modern declarative UI
- **Clean Architecture** - Domain/Data/Presentation layers
- **Tuist Modularization** - Scalable multi-module structure
- **AI Collaboration Guide** - `.claude/CLAUDE.md` for AI assistants
- **Clear Naming Conventions** - Predictable file locations

## Quick Start

### Prerequisites

- Xcode 16.0+
- [Tuist](https://tuist.io) 4.0+

### Installation

```bash
# Clone the repository
git clone https://github.com/Allen-han21/ios-template-ai.git
cd ios-template-ai

# Generate Xcode project
tuist generate

# Open in Xcode
open iOSTemplateAI.xcworkspace
```

## Project Structure

```
ios-template-ai/
├── Projects/
│   ├── App/                    # Main app target
│   ├── Features/               # Feature modules
│   │   └── Home/
│   ├── Core/                   # Core modules
│   │   ├── Domain/             # Business logic
│   │   ├── Data/               # Data layer
│   │   └── Common/             # Shared utilities
│   └── DesignSystem/           # UI components
├── Tuist/                      # Tuist configuration
└── .claude/CLAUDE.md           # AI collaboration guide
```

## Working with AI (Claude Code)

This template is optimized for AI-assisted development:

1. **Clear structure** - AI can easily navigate and understand the codebase
2. **Consistent naming** - Predictable patterns for files and types
3. **CLAUDE.md guide** - Detailed instructions for AI assistants

### Example Prompts

- "Add a new Settings feature with dark mode toggle"
- "Create a Product entity and FetchProductsUseCase"
- "Add unit tests for HomeViewModel"

## Adding a New Feature

```bash
# 1. Create feature directory
mkdir -p Projects/Features/Settings/Sources

# 2. Add Project.swift (see template in .claude/CLAUDE.md)

# 3. Update Workspace.swift

# 4. Regenerate
tuist generate
```

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with [Claude Code](https://claude.ai/code)
