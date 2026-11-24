plugins {
    id("org.jetbrains.kotlin.jvm") version "1.8.0-Beta"
    application
}

application {
    mainClass.set("MainKt")
}

tasks.named<JavaExec>("run") {
    workingDir = rootProject.projectDir
}

dependencies {
    implementation(project(":tools"))
    testImplementation(kotlin("test"))
}

tasks.test {
    useJUnitPlatform()
}