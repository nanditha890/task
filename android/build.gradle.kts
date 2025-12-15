plugins {
    // Include the Android Gradle plugin here WITHOUT `apply true`
    id("com.android.application") version "8.6.1" apply false
    id("org.jetbrains.kotlin.android") version "2.1.0" apply false

    // Include Google services and Firebase Crashlytics plugins here too
    id("com.google.gms.google-services") version "4.4.4" apply false
    id("com.google.firebase.crashlytics") version "3.0.6" apply false
}

buildscript {
    // Not needed in new plugin DSL setups: Remove classpath declarations
    // Everything above should handle it
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Optional: Move build outputs to parent directory (same as Flutter default)
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
