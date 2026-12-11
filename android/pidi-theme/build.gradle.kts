// Módulo de librería Android con el tema PIDI Material 3 para Jetpack Compose.
// Escrito para Android Gradle Plugin 9, que ya compila Kotlin por sí mismo: no se aplica
// org.jetbrains.kotlin.android. Si el proyecto sigue en AGP 8, agrega
// id("org.jetbrains.kotlin.android") después de com.android.library.
// Ajusta compileSdk y el Compose BOM a los que ya usa el equipo.
plugins {
    id("com.android.library")
    id("org.jetbrains.kotlin.plugin.compose")
    id("maven-publish")
}

android {
    namespace = "mx.ine.pidi.theme"
    // Compose BOM 2026.12.00 pide compilar contra Android 37.1 (versión menor de API).
    compileSdk {
        version = release(37) { minorApiLevel = 1 }
    }

    defaultConfig {
        minSdk = 24
    }

    buildFeatures {
        compose = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    publishing {
        singleVariant("release")
    }
}

dependencies {
    // Usa el mismo Compose BOM que las apps del equipo.
    val composeBom = platform("androidx.compose:compose-bom:2026.12.00")
    api(composeBom)
    api("androidx.compose.material3:material3")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.ui:ui")
}

// Publicación en el repositorio Maven interno: ./gradlew :pidi-theme:publish
publishing {
    publications {
        register<MavenPublication>("release") {
            groupId = "mx.ine.pidi"
            artifactId = "pidi-theme"
            version = "1.4.0"
            afterEvaluate { from(components["release"]) }
        }
    }
}
