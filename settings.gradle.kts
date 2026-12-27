rootProject.name = "studio-sessions"

// Every java/<section>/<lesson> folder with a lesson.md is a project, so a new lesson needs no
// change here. java/basics/string-methods becomes :basics:string-methods.
file("java").walk().maxDepth(3)
    .filter { it.name == "lesson.md" }
    .map { it.parentFile }
    .sorted()
    .forEach { lesson ->
        val section = lesson.parentFile
        include(":${section.name}:${lesson.name}")
        project(":${section.name}").projectDir = section
        project(":${section.name}:${lesson.name}").projectDir = lesson
    }
