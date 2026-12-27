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

    // CI runs this so an answer can't reach main by accident: every starter test has to fail
    // with its TODO error. A wrong answer fails too, but with a different error.
    val testSources = the<SourceSetContainer>()["test"]
    tasks.register<Test>("checkStarter") {
        group = "verification"
        description = "Fails unless every starter test stops at its TODO."
        testClassesDirs = testSources.output.classesDirs
        classpath = testSources.runtimeClasspath
        // The failures are expected, so they don't stop the build or fill the log.
        ignoreFailures = true
        testLogging { setEvents(emptyList<String>()) }

        val notBlank = mutableListOf<String>()
        addTestListener(object : TestListener {
            override fun beforeSuite(suite: TestDescriptor) = Unit
            override fun afterSuite(suite: TestDescriptor, result: TestResult) = Unit
            override fun beforeTest(test: TestDescriptor) = Unit
            override fun afterTest(test: TestDescriptor, result: TestResult) {
                // assertThrows and assertDoesNotThrow wrap the TODO error, so look at the causes too.
                // Passed and skipped tests have no error, so they're reported as well.
                val errors = generateSequence(result.exception) { it.cause }
                if (errors.none { it.message.orEmpty().startsWith("TODO") }) {
                    notBlank += "${test.className}.${test.name}"
                }
            }
        })
        doLast {
            if (notBlank.isNotEmpty()) {
                throw GradleException("These tests should fail with a TODO error: $notBlank")
            }
        }
    }
}
