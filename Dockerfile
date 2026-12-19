FROM mobiledevops/android-sdk-image:37.0.0

COPY . .

RUN ./gradlew lintDebug testDebugUnitTest assembleRelease
