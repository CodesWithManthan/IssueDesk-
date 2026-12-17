allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Some old plugins (like media_store_plus) are compiled against Android 33.
// This forces them to use compileSdk 36. It must come BEFORE evaluationDependsOn.
subprojects {
    if (name != "app") {
        val forceCompileSdk = Action<Project> {
            val androidExt = extensions.findByName("android") ?: return@Action
            try {
                androidExt.javaClass
                    .getMethod("compileSdkVersion", Int::class.javaPrimitiveType)
                    .invoke(androidExt, 36)
            } catch (e: Exception) {
                logger.warn("compileSdk override failed for $name: ${e.message}")
            }
        }
        if (state.executed) {
            forceCompileSdk.execute(this)
        } else {
            afterEvaluate(forceCompileSdk)
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}