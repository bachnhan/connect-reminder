---
name: manage-project-config
description: Modify target properties, compile settings, package dependencies, or add resources using XcodeGen project.yml. Use when the user asks to add dependencies, change targets, or edit Xcode configs.
---

# Managing Xcode Project Configurations (XcodeGen)

This repository uses **XcodeGen** to manage the Xcode workspace and project settings (`ConnectReminder.xcodeproj`) dynamically through a single configuration file: [project.yml](file:///Users/cation/connect-reminder/project.yml).

Follow these rules when changing project settings, adding package dependencies, or defining resources:

## 1. Do NOT touch .xcodeproj directly
AI agents should never attempt to modify the contents of `ConnectReminder.xcodeproj/project.pbxproj` manually. Doing so will corrupt the project.
*   Always make your changes in [project.yml](file:///Users/cation/connect-reminder/project.yml).
*   Run `xcodegen generate` to update the Xcode project layout automatically.

## 2. Common Configurations in project.yml

### A. Adding Swift Package Dependencies
To add a Swift Package dependency (e.g., Firebase, Alamofire):
1.  Define the package source in the root `packages` section.
2.  Link the package product in the target's `dependencies` section.

```yaml
packages:
  Alamofire:
    url: https://github.com/Alamofire/Alamofire
    from: 5.8.0

targets:
  ConnectReminder:
    ...
    dependencies:
      - package: Alamofire
```

### B. Modifying Target Settings & Info.plist
To add app permissions (e.g. camera, local networks) or target flags:
1.  If the setting belongs to build settings, add it to `settings` under target.
2.  If the setting belongs to Info.plist, add it under `info` (XcodeGen will merge it when generating targets with `GENERATE_INFOPLIST_FILE: true`).

```yaml
targets:
  ConnectReminder:
    type: application
    platform: iOS
    deploymentTarget: "17.0"
    settings:
      GENERATE_INFOPLIST_FILE: true
      DEVELOPMENT_TEAM: "" # Set your team ID here if code signing is required
    info:
      plist:
        NSCameraUsageDescription: "Ứng dụng cần quyền camera."
```

## 3. Workflow for Agents

1.  **Modify project.yml:** Add/edit fields precisely. Keep indentation correct (YAML standard).
2.  **Regenerate:** Run `xcodegen generate`. Ensure it logs `Created project at /Users/cation/connect-reminder/ConnectReminder.xcodeproj`.
3.  **Validate Compile:** Run `xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build` to verify the new package or compile flag compiles cleanly.
