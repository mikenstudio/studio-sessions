import org.gradle.api.tasks.testing.logging.TestExceptionFormat

// The setup every lesson shares. Lessons don't have build files of their own.

// -Psolution runs the tests against the reference solution instead of the starter.
val useSolution = providers.gradleProperty("solution").isPresent

subprojects {
    // Skip the section folders, such as java/basics, which only hold lessons.
    if (!file("lesson.md").exists()) return@subprojects

    apply(plugin = "java")

    repositories {
        mavenCentral()
    }

    extensions.configure<JavaPluginExtension> {
        toolchain {
            languageVersion = JavaLanguageVersion.of(25)
        }
        if (useSolution) {
            sourceSets["main"].java.setSrcDirs(listOf("src/solution/java"))
        }
    }

    dependencies {
        "testImplementation"(platform("org.junit:junit-bom:6.1.3"))
        "testImplementation"("org.junit.jupiter:junit-jupiter")
        "testRuntimeOnly"("org.junit.platform:junit-platform-launcher")
    }

    tasks.withType<Test>().configureEach {
        useJUnitPlatform()
        // Always run, so a second run shows results and not "UP-TO-DATE".
        outputs.upToDateWhen { false }
        // Say what passed, and why the rest failed, without a page of stack trace.
        testLogging {
            events("passed", "failed", "skipped")
            exceptionFormat = TestExceptionFormat.FULL
            showStackTraces = false
        }
    }
}
