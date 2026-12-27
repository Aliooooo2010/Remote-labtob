# Build status for this generated package

The source project and resource JSON files were checked, and packet handlers were adjusted to schedule game-state work through the NeoForge payload context.

A compiled JAR is **not included**. The build was attempted in the generation environment, but Gradle could not be downloaded because DNS/network access to `services.gradle.org` was unavailable. The machine has Java 21 but no installed Gradle distribution or cached NeoForge dependencies. Do not rename this source ZIP to `.jar`.

To produce the installable JAR on a machine with Java 21 and internet access, run:

```sh
./gradlew build
```

The resulting file should appear under `build/libs/` after Gradle completes successfully.
