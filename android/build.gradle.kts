// D:\My files\Drilling_mud_app\mobile_application\android\build.gradle.kts

// 1. Define Plugins Block (This is what was missing!)
plugins {
    // Define the Android Application plugin and give it the version Gradle needs
    id("com.android.application") version "8.1.1" apply false 
    
    // If you have Kotlin in your project, you should add it here too:
    id("org.jetbrains.kotlin.android") version "1.9.22" apply false 
}

// 2. Configure repositories (where Gradle finds plugins/dependencies)
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 3. Directory configuration logic (kept from your original file)
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}