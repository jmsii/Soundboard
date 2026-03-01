# ButtonApp — iOS Soundboard

A soundboard application for iOS built with SwiftUI.

## Prerequisites

- macOS 12 or later
- Xcode 15+
- XcodeGen

## Installation

Install XcodeGen using Homebrew:

```bash
brew install xcodegen
```

## Setup

Generate the Xcode project:

```bash
cd ButtonApp
xcodegen generate
```

## Building and Running

1. Open the generated project:

```bash
open ButtonApp.xcodeproj
```

2. In Xcode, select a simulator or connected device
3. Press Cmd+R to build and run the app

## Project Structure

```
ButtonApp/
├── project.yml           # XcodeGen configuration
├── ButtonApp/
│   ├── Assets.xcassets/  # Image and color assets
│   ├── Models/           # Data models
│   ├── Services/         # Business logic services
│   └── Views/            # SwiftUI views
```

## Development

All source files are organized by feature. Each section contains Models, Services, and Views as needed.
