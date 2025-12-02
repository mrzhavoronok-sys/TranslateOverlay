# General Android rules
-optimizationpasses 5
-dontusemixedcaseclassnames
-verbose
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Keep classes
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Service
-keep public class * extends android.app.IntentService
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider
-keep public class * extends android.app.backup.BackupAgent
-keep public class * extends android.preference.Preference
-keep public class * extends android.view.View
-keep public class * extends android.accessibilityservice.AccessibilityService

# Kotlin
-keep class kotlin.** { *; }
-keepclasseswithmembers class kotlin.** { *; }
-keep class kotlinx.** { *; }
-keepclasseswithmembers class kotlinx.** { *; }

# Coroutines
-keep class kotlinx.coroutines.** { *; }
-keepnames class kotlinx.coroutines.internal.MainDispatcherFactory {}

# Keep Retrofit
-keep class retrofit2.** { *; }
-keepclasseswithmembers class retrofit2.** { *; }
-keepattributes Signature
-keepattributes Exceptions

# Keep OkHttp
-keep class okhttp3.** { *; }
-keepclasseswithmembers class okhttp3.** { *; }

# Keep Serialization
-keepattributes RuntimeVisibleAnnotations
-keepattributes RuntimeVisibleParameterAnnotations
-keepattributes RuntimeVisibleTypeAnnotations
-keep class kotlinx.serialization.** { *; }
-keepclasseswithmembers class kotlinx.serialization.** { *; }

# Keep Room
-keep class androidx.room.** { *; }
-keepclasseswithmembers class androidx.room.** { *; }

# Keep Hilt
-keep class dagger.hilt.** { *; }
-keep class javax.inject.** { *; }
-keepclasseswithmembers class com.translateoverlay.di.** { *; }

# Keep Model Classes
-keep class com.translateoverlay.domain.model.** { *; }
-keep class com.translateoverlay.data.remote.dto.** { *; }

# Keep Compose
-keep class androidx.compose.** { *; }
-keepclasseswithmembers class androidx.compose.** { *; }

# Keep Navigation
-keep class androidx.navigation.** { *; }
-keepclasseswithmembers class androidx.navigation.** { *; }

# Remove logs
-assumenosideeffects class timber.log.Timber {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
