# proguard-rules.pro — ProGuard/R8 rules
# BS-Cheat Native — TIKI Build

# Keep JNI bridge — native methods dipanggil dari C++
-keep class com.bscheat.NativeBridge { *; }
-keep class com.bscheat.EntityData { *; }
-keep class com.bscheat.AimConfig { *; }
-keep class com.bscheat.Mode { *; }

# Keep native method names — JNI lookup by name
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep enum values — Mode enum
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep service classes — dipanggil dari AndroidManifest
-keep class com.bscheat.CheatService { *; }
-keep class com.bscheat.OverlayService { *; }

# Keep overlay view
-keep class com.bscheat.EspView { *; }
-keep class com.bscheat.FloatingMenu { *; }

# AndroidX
-dontwarn androidx.**
