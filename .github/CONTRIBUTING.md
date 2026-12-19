# Contributing to Android CI demo

Thank you for your interest in contributing! Please follow the [code of conduct](CODE_OF_CONDUCT.md).

## Development setup

1. Fork and clone the repository
2. Create a branch: `git checkout -b feat/my-feature`
3. Run the same checks as the CI. You only need Docker:

   ```sh
   docker build -t android-ci-demo .
   ```

   With a local Android SDK and JDK 21 or newer, you can also run `./gradlew lintDebug testDebugUnitTest assembleRelease`.

## Update the build image

The tag of `mobiledevops/android-sdk-image` is in `Dockerfile`, `.github/workflows/ci.yml`, `.gitlab-ci.yml`, `.circleci/config.yml`, `.travis.yml` and `README.md`. Dependabot only updates the `Dockerfile`, so change the other files in the same pull request. The CI fails if the tags differ.

Keep `compileSdk` and `buildToolsVersion` in `app/build.gradle.kts` in line with the [packages of the image](https://github.com/MobileDevOps/android-sdk-image/blob/master/packages.txt). Otherwise every build downloads the missing packages.

## Dependencies

All versions are in `gradle/libs.versions.toml`. Update Gradle with `./gradlew wrapper --gradle-version <version> --gradle-distribution-sha256-sum <checksum>`. The checksums are on the [Gradle release page](https://gradle.org/release-checksums/).

## Pull requests

1. Make sure the Docker build passes
2. Add your change to `CHANGELOG.md` under `[Unreleased]`
3. Open a pull request against `master` with a descriptive title

Use [Conventional Commits](https://www.conventionalcommits.org) for commit messages, for example `feat:`, `fix:`, `docs:` or `chore:`.
