![Android CI Demo: one Android app, built in every CI service](docs/social.png)

# Android CI demo

[![CI](https://github.com/MobileDevOps/android-ci-demo/actions/workflows/ci.yml/badge.svg)](https://github.com/MobileDevOps/android-ci-demo/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/github/license/MobileDevOps/android-ci-demo)](LICENSE)

Working CI configurations for an Android app, ready to copy into your own project. GitHub Actions, GitLab CI/CD and CircleCI all run the same build in the same Docker image, so you don't have to install the Android SDK in your pipeline.

## How it works

Every build job starts in a container of [mobiledevops/android-sdk-image](https://github.com/MobileDevOps/android-sdk-image). The image already contains the JDK, the Android SDK and the accepted SDK licenses. The job only has to check out the code and start Gradle:

```mermaid
flowchart LR
    push([Push]) --> checkout
    subgraph image [Container: android-sdk-image]
        checkout[Checkout] --> lint[Lint] --> test[Unit tests] --> build[Release build]
    end
    build --> apk([APK and reports])
```

| Step | Gradle task | Result |
|---|---|---|
| Lint | `lintDebug` | Report in `app/build/reports` |
| Unit tests | `testDebugUnitTest` | Report in `app/build/reports`, JUnit XML in `app/build/test-results` |
| Release build | `assembleRelease` | Unsigned APK in `app/build/outputs/apk/release` |

## CI configurations

| Service | Configuration | Saved by the job |
|---|---|---|
| [GitHub Actions](#github-actions) | [.github/workflows/ci.yml](.github/workflows/ci.yml) | APK, reports |
| [GitLab CI/CD](#gitlab-cicd) | [.gitlab-ci.yml](.gitlab-ci.yml) | APK, reports, test results |
| [CircleCI](#circleci) | [.circleci/config.yml](.circleci/config.yml) | APK, test results |

### GitHub Actions

The `container` key runs all steps of the job in the image:

```yaml
jobs:
  build:
    runs-on: ubuntu-latest
    container: mobiledevops/android-sdk-image:37.0.0
    steps:
      - uses: actions/checkout@v7
      - uses: gradle/actions/setup-gradle@v6
        with:
          cache-provider: basic
      - run: ./gradlew lintDebug testDebugUnitTest assembleRelease
```

The steps of the [complete workflow](.github/workflows/ci.yml):

| Step | What it does |
|---|---|
| `actions/checkout` | Checks out the code |
| `gradle/actions/setup-gradle` | Caches the Gradle dependencies and validates the Gradle wrapper |
| Lint, Test, Build | Run one Gradle task each, so that you see at once which one failed |
| `actions/upload-artifact` | Saves the reports, also after a failed build, and the APK |

There is no `actions/setup-java` and no step that installs the Android SDK, because both are in the image. A second job checks that all CI files use the same image version.

### GitLab CI/CD

The `image` key sets the image for all jobs:

```yaml
image: mobiledevops/android-sdk-image:37.0.0

release_build:
  script:
    - ./gradlew lintDebug testDebugUnitTest assembleRelease
```

The [complete configuration](.gitlab-ci.yml) also shows the test results in merge requests. See the [pipelines on GitLab](https://gitlab.com/mobiledevops/android-ci-demo/pipelines).

### CircleCI

The `docker` executor runs the job in the image:

```yaml
jobs:
  build:
    docker:
      - image: mobiledevops/android-sdk-image:37.0.0
    steps:
      - checkout
      - run: ./gradlew lintDebug testDebugUnitTest assembleRelease
```

The [complete configuration](.circleci/config.yml) clones this public repository over HTTPS instead of using `checkout`, so it works without a deploy key.

## Use it in your project

1. Copy the configuration file of your CI service.
2. Set `compileSdk` and `buildToolsVersion` to versions that [the image contains](https://github.com/MobileDevOps/android-sdk-image#whats-inside). Gradle downloads other versions in every build.
3. Check that your Gradle version [supports the JDK of the image](https://github.com/MobileDevOps/android-sdk-image#choose-the-java-version).
4. Keep the fixed image tag. With `latest`, a new image can change your build.

## Run it on your machine

You only need Docker. The [Dockerfile](Dockerfile) uses the same image and runs the same tasks as the CI:

```sh
docker build -t android-ci-demo .
```

To get the APK in `app/build/outputs/apk/release`, mount the project instead:

```sh
docker run --rm -v "$PWD:/home/mobiledevops/app" \
  mobiledevops/android-sdk-image:37.0.0 \
  ./gradlew assembleRelease
```

On arm64 machines, Docker has to [emulate x86_64](https://github.com/MobileDevOps/android-sdk-image#run-it-on-arm64) for some SDK tools. Docker Desktop does this by default.

## Toolchain

| Component | Version |
|---|---|
| Build image | `mobiledevops/android-sdk-image:37.0.0` |
| JDK | 25, from the image |
| Gradle | 9.9.4 |
| Android Gradle Plugin | 9.5.3, with built-in Kotlin |
| `compileSdk` | 37.2 |
| `targetSdk` | 37 |
| `minSdk` | 36 |
| Build Tools | 37.0.0 |

The library versions are in [gradle/libs.versions.toml](gradle/libs.versions.toml).

## Planned features

- [ ] UI tests
- [ ] Different app configurations (application ID)
- [ ] Signing the app with different key stores
- [ ] Crash reporting integration
- [ ] Analytics integration
- [ ] Upload to the Google Play Store

## Contributing

Contributions are welcome. Please read the [contributing guide](.github/CONTRIBUTING.md) and the [code of conduct](.github/CODE_OF_CONDUCT.md) first. For help, see [SUPPORT](.github/SUPPORT.md).

## License

[MIT](LICENSE)
