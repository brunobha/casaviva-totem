plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "org.casavivachurg.casaviva_totem"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "org.casavivachurg.casaviva_totem"
        // Clover Kiosk roda Android 10 (API 29); o padrão do Flutter é menor.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    // SDK Clover (kiosk, modo cliente, travar tela, impressora).
    // CONFIRMAR VERSÃO COM A CLOVER (341 = mais recente no Maven Central em 2026-11).
    // O SDK exige gson "strictly 2.9.1", que conflita com o tink do
    // flutter_secure_storage (2.13.x): o gson do SDK sai e fica o mais novo.
    implementation("com.clover.sdk:clover-android-sdk:341") {
        exclude(group = "com.google.code.gson", module = "gson")
    }
    implementation("com.google.code.gson:gson:2.13.2")
    // QR Code desenhado no cupom (CupomRenderer).
    implementation("com.google.zxing:core:3.5.4")
}
