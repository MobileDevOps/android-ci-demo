![Android CI Demo: one Android app, built in every CI service](docs/social.png)

# Android CI demo

[![CI](https://github.com/MobileDevOps/android-ci-demo/actions/workflows/ci.yml/badge.svg)](https://github.com/MobileDevOps/android-ci-demo/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/github/license/MobileDevOps/android-ci-demo)](LICENSE)

Working CI configurations for an Android app, ready to copy into your own project. Every service runs the same build in the same Docker image, [mobiledevops/android-sdk-image](https://github.com/MobileDevOps/android-sdk-image), so you don't have to install the Android SDK in your pipeline.

## CI configurations

| Service | Configuration |
|---|---|
| GitHub Actions | [.github/workflows/ci.yml](.github/workflows/ci.yml) |
| GitLab CI/CD | [.gitlab-ci.yml](.gitlab-ci.yml) ([pipelines](https://gitlab.com/mobiledevops/android-ci-demo/pipelines)) |
| CircleCI | [.circleci/config.yml](.circleci/config.yml) |
| Travis CI | [.travis.yml](.travis.yml) |
| Docker | [Dockerfile](Dockerfile) |

All of them run Android lint, the unit tests and the release build:

```sh
./gradlew lintDebug testDebugUnitTest assembleRelease
```

The release APK is unsigned.

## Run it on your machine

You only need Docker:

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
