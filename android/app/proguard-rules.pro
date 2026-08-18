##############################
# 🌙 SMART TILAWAH - PROGUARD #
##############################

# ---- Flutter Core ----
-keep class io.flutter.app.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.**

# ---- AndroidX ----
-keep class androidx.lifecycle.** { *; }
-keep class androidx.core.** { *; }
-keep class androidx.annotation.Keep

# ---- Material & Kotlin ----
-keep class com.google.android.material.** { *; }
-dontwarn com.google.android.material.**
-keep class kotlin.Metadata { *; }
-dontwarn kotlin.**
-dontwarn org.jetbrains.annotations.**

# ---- Serialization Safety ----
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# ---- Flutter Entry Points ----
-keep class com.etilawah.smart_tilawah.MainActivity { *; }
-keep class io.flutter.plugins.GeneratedPluginRegistrant { *; }
