# Expo and React Native

Use this reference for the affected package that declares `expo` or `react-native`. In a mixed monorepo, route a Next.js or other web package by its own manifest and runtime.

## Discover the target

- Read the package scripts, Expo SDK or React Native version, app configuration, and the nearest related screen. Inspect native projects and config plugins when the change crosses the native boundary.
- Identify the active navigation, theme and state patterns. Check whether the project runs in Expo Go, a development build, or a bare native app before choosing how to launch it.
- Use the repository's installed package manager and scripts. For version-specific APIs, check the documentation for its Expo SDK or React Native version.

## Build native UI

- Use the existing native primitives, theme, and navigation conventions. Apply safe-area insets and keyboard avoidance using the approach already established in the app.
- Check platform text scaling, accessibility labels and roles, touch targets, and Android back behavior or iOS gestures where they affect the flow. Preserve reduced-motion preferences for animated interactions.
- Follow [Web and Mobile UI](ui-ux.md) for new screens or material UI changes.

## Select Expo guidance

For Expo projects, load only the available skill that addresses the current decision. Preserve the project's stack and dependency approvals.

| Decision | Skill |
| --- | --- |
| Native screen layout and platform conventions | `expo-native-ui` |
| Themes, typography and shared tokens | `expo-design-system` |
| SwiftUI or Compose controls via `@expo/ui` | `expo-ui` |
| Motion, gestures, transitions or haptics | `expo-animation` |
| Expo Router routes, stacks, tabs and deep links | `expo-router` |
| Requests, cache, retries and offline states | `expo-data-fetching` |

## Verify on the affected platform

Honor required checks. For changed UI or native behavior use one relevant run on a simulator, emulator or local test device for both UI and platform evidence. Exercise navigation and the relevant loading, error, or recovery states. If iOS and Android are both affected, verify each available platform and list any missing coverage. Use the project's authorized local workflow for development builds and native dependencies. On macOS, prefer local iOS Simulator or Android Emulator. Use `eas-simulator` only for authorized remote Expo simulator sessions. Confirm any unapproved uploads or charges before proceeding.
