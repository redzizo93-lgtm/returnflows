# ReturnFlow ProGuard Rules

# Keep WebView JS interface
-keepclassmembers class com.returnflow.app.MainActivity$NetworkBridge {
    public *;
}

# Firebase
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Keep app classes
-keep class com.returnflow.app.** { *; }

# Kotlin
-keep class kotlin.** { *; }
-dontwarn kotlin.**
