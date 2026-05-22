# Android 16KB Page-Size Compliance Notes

This project is configured for Android 15+ / API 35 with 16KB page-size safe native packaging.

## Current project config

- AGP: `8.7.3` (`android/settings.gradle`)
- Gradle wrapper: `8.12` (`android/gradle/wrapper/gradle-wrapper.properties`)
- `compileSdk`: `35`
- `targetSdk`: `35`
- `ndkVersion`: `28.0.13004108`
- JNI packaging: `useLegacyPackaging = false`

## Verify native libs after each dependency/plugin update

1. Build release AAB:

```bash
flutter build appbundle --release
```

2. Run alignment check:

```bash
./android/check_16kb_alignment.sh
```

Expected result: all `.so` files must report `min_LOAD_align >= 0x4000`.

## For custom native code or custom plugins

If you add native modules later, enforce flexible page sizes and 16KB linker alignment:

- CMake:

```cmake
set(ANDROID_SUPPORT_FLEXIBLE_PAGE_SIZES ON)
target_link_options(${PROJECT_NAME} PRIVATE "-Wl,-z,max-page-size=16384")
```

- ndk-build:

```make
LOCAL_LDFLAGS += "-Wl,-z,max-page-size=16384"
```

Avoid hardcoding `4096` page-size assumptions. Use runtime page-size APIs (for example
`sysconf(_SC_PAGESIZE)`).
