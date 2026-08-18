pluginManagement {
    val flutterSdkPath = File("C:/flutter")
    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

// 🔌 Plugin setup (AGP + Kotlin + Flutter)
plugins {
    id("dev.flutter.flutter-plugin-loader")
    id("com.android.application") version "8.11.1" apply false
    id("org.jetbrains.kotlin.android") version "2.2.20" apply false
    id("com.google.gms.google-services") version "4.4.2" apply false
}

// 🧩 Modul utama app
include(":app")

// 📛 Nama root project
rootProject.name = "smart_tilawah"