# Copilot Instructions

## Project overview

Small Android app that shows how to build Android apps in different CI services with the Docker image `mobiledevops/android-sdk-image`. The CI configurations are the product, the app is only the thing they build.

## Tech stack

- Kotlin, Android Views with view binding, Material 3, Navigation component
- Gradle with Kotlin DSL and a version catalog (`gradle/libs.versions.toml`)
- Android Gradle Plugin with built-in Kotlin: do not add the `org.jetbrains.kotlin.android` plugin

## Conventions

- Add dependencies to the version catalog, never with a version in `app/build.gradle.kts`
- Keep the app close to the Android Studio template
- All CI services run the same Gradle tasks: `lintDebug testDebugUnitTest assembleRelease`
- Use a fixed image tag, never `latest`, and the same tag in the Dockerfile, all CI files and the README
- `compileSdk` and `buildToolsVersion` must be installed in the image

## Testing

- JUnit 4 for local tests
- Run all checks with: `docker build -t android-ci-demo .`
- Instrumented tests need a device or emulator. The image has no emulator, so the CI does not run them.
