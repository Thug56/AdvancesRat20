# ==================== #
# PROJECT SPECIFIC RULES
# ==================== #

# Keep the main malware package completely intact
-keep class com.security.system.** { *; }
-keepclassmembers class com.security.system.** { *; }
-keepnames class com.security.system.** { *; }

# Keep all inner classes and members
-keepclassmembers class com.security.system.*$* { *; }

# ==================== #
# ANDROID COMPONENTS
# ==================== #

# Keep all Android components
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Service
-keep public class * extends android.app.IntentService
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider
-keep public class * extends android.app.Application
-keep public class * extends android.app.backup.BackupAgent
-keep public class * extends android.preference.Preference

# Keep Activity and Service constructors
-keepclasseswithmembers class * extends android.app.Activity {
    public <init>();
}
-keepclasseswithmembers class * extends android.app.Service {
    public <init>();
}

# Keep Application classes
-keep class * extends android.app.Application {
    *;
}

# ==================== #
# NATIVE METHODS
# ==================== #

# Keep native methods for JNI
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep JNI interface implementations
-keep class * implements your.package.JNIInterface { *; }

# ==================== #
# REFLECTION PROTECTION
# ==================== #

# Keep classes that are accessed via reflection
-keep class com.security.system.MainActivity { *; }
-keep class com.security.system.KeyloggerService { *; }
-keep class com.security.system.SMSInterceptor { *; }
-keep class com.security.system.DataStorageManager { *; }
-keep class com.security.system.DataExporter { *; }
-keep class com.security.system.StealthManager { *; }
-keep class com.security.system.PersistenceManager { *; }

# Keep methods called via reflection
-keepclassmembers class com.security.system.** {
    public void on***(...);
    public boolean is***(...);
    public *** get***(...);
    public void set***(...);
}

# Keep all public methods in critical classes
-keepclassmembers class com.security.system.KeyloggerService {
    public *;
}
-keepclassmembers class com.security.system.SMSInterceptor {
    public *;
}

# ==================== #
# SERIALIZATION & PARCELABLE
# ==================== #

# Keep Parcelable classes
-keep class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Keep Serializable classes
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}

# ==================== #
# ANNOTATIONS
# ==================== #

# Keep annotations
-keepattributes *Annotation*
-keepattributes RuntimeVisibleAnnotations, RuntimeInvisibleAnnotations
-keepattributes RuntimeVisibleParameterAnnotations, RuntimeInvisibleParameterAnnotations

# Keep annotation classes
-keep @interface *

# ==================== #
# ENUMS & INNER CLASSES
# ==================== #

# Keep enums
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
    public ** get*();
    public void set*(**);
}

# Keep inner classes
-keep class com.security.system.*$* { *; }

# ==================== #
# RESOURCE ACCESS
# ==================== #

# Keep resource class members
-keepclassmembers class **.R$* {
    public static <fields>;
}

# Keep resource IDs for runtime lookup
-keep class **.R
-keep class **.R$* {
    <fields>;
}

# ==================== #
# NETWORK & API MODELS
# ==================== #

# Keep data classes for network communication
-keep class com.security.system.** { 
    public *** to***(...);
    public static *** from***(...);
}

# Keep classes with @Keep annotation
-keep @androidx.annotation.Keep class * {*;}
-keepclasseswithmembers @androidx.annotation.Keep class * {
    *;
}

# ==================== #
# CUSTOM RULES FOR MALWARE STEALTH
# ==================== #

# Keep all logging methods (but they won't output in release)
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
    public static *** wtf(...);
}

# Keep stack trace elements for debugging
-keepattributes LineNumberTable, SourceFile, Signature, 
                InnerClasses, EnclosingMethod

# Rename source file attribute to hide original names
-renamesourcefileattribute SourceFile

# Keep generic types for reflection
-keepattributes Signature

# Keep exception classes and messages
-keepclassmembers class * extends java.lang.Exception {
    public <init>(java.lang.String);
}

# Keep callback methods
-keepclassmembers class * {
    void onClick*(...);
    void onItemClick*(...);
    boolean onLongClick*(...);
    void on***(android.view.View);
}

# ==================== #
# THIRD-PARTY LIBRARIES
# ==================== #

# Keep OkHttp
-keep class okhttp3.** { *; }
-keep interface okhttp3.** { *; }
-dontwarn okhttp3.**

# Keep Retrofit
-keep class retrofit2.** { *; }
-keepclasseswithmembers class * {
    @retrofit2.http.* <methods>;
}
-dontwarn retrofit2.**

# Keep Kotlin coroutines
-keep class kotlinx.coroutines.** { *; }
-dontwarn kotlinx.coroutines.**

# Keep AndroidX components
-keep class androidx.** { *; }
-dontwarn androidx.**

# ==================== #
# METHOD NAME OBFUSCATION CONTROL
# ==================== #

# Don't obfuscate critical method names
-keepclassmembers class com.security.system.DataStorageManager {
    public void store***(...);
    public *** get***(...);
    public void export***(...);
}

-keepclassmembers class com.security.system.KeyloggerService {
    public void on***(...);
    protected void on***(...);
}

# Keep service lifecycle methods
-keepclassmembers class * extends android.app.Service {
    public void on***(...);
    protected void on***(...);
    public int on***(...);
}

# ==================== #
# STRING CONSTANTS PROTECTION
# ==================== #

# Keep string constants that might be used in reflection
-keepclassmembers class com.security.system.Constants {
    public static final *** *;
}

# Keep class names for Intent filters
-keepclasseswithmembers class * {
    @android.content.IntentFilter <methods>;
}

# ==================== #
# DEBUGGING & DEVELOPMENT
# ==================== #

# Remove debug logging in production
-assumenosideeffects class android.util.Log {
    public static boolean isLoggable(java.lang.String, int);
    public static int d(...);
    public static int v(...);
    public static int i(...);
    public static int w(...);
    public static int e(...);
}

# Keep minimal debugging info
-keepattributes LineNumberTable, SourceFile

# ==================== #
# SECURITY & CRYPTOGRAPHY
# ==================== #

# Keep cryptographic classes
-keep class android.security.** { *; }
-keep class androidx.security.** { *; }
-keep class java.security.** { *; }
-keep class javax.crypto.** { *; }

# Keep key management classes
-keep class * implements java.security.Key {
    *;
}

# ==================== #
# FINAL OPTIMIZATIONS
# ==================== #

# Optimize the code
-optimizations !code/simplification/cast,!field/*,!class/merging/*
-optimizationpasses 5
-allowaccessmodification
-mergeinterfacesaggressively

# Don't generate verbose output
-dontnote
-dontwarn

# Keep package names for some libraries
-keepnames class kotlin.** { *; }
-keepnames class org.jetbrains.** { *; }

# ==================== #
# MALWARE-SPECIFIC PROTECTIONS
# ==================== #

# Keep all accessibility service components
-keep class * extends android.accessibilityservice.AccessibilityService {
    *;
}

# Keep broadcast receivers
-keep class * extends android.content.BroadcastReceiver {
    *;
}

# Keep content providers
-keep class * extends android.content.ContentProvider {
    *;
}

# Keep all classes in security package hierarchy
-keep class com.security.** { *; }

# Prevent obfuscation of method parameters (for reflection)
-keepattributes RuntimeVisibleParameterAnnotations

# Keep resource binding classes
-keep class butterknife.** { *; }
-keep class **$$ViewBinder { *; }

# Keep data binding classes
-keep class android.databinding.** { *; }
-keepclasseswithmembers class * {
    public <init>(android.content.Context, android.util.AttributeSet);
    public <init>(android.content.Context, android.util.AttributeSet, int);
}

# Final rule - don't obfuscate entry points
-keep class com.security.system.MainActivity {
    public static void main(java.lang.String[]);
}