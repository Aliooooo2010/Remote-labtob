# Remote Laptop

Minecraft Java **1.21.1** · **NeoForge 21.1.268** · **Java 21**

## Build

Run `./gradlew build` (Windows: `gradlew.bat build`) with Java 21. The first build needs internet access to download Gradle and the NeoForge/Minecraft development dependencies. The compiled mod JAR is written to `build/libs/`.

## Use

- Craft the Remote Laptop using the recipe in `src/main/resources/data/remotelaptop/recipe/remote_laptop.json`.
- Hold it and **sneak + right-click a block** to save that block's dimension, coordinates, and default display name.
- **Right-click air** while holding it to open the laptop directory.
- Use **Open**, **Rename**, or **Delete** for a saved entry.
- Each laptop stores up to 256 entries in an item data component.

## Remote-menu compatibility and safety

The server validates the saved dimension, checks that the target chunk is already loaded, and does not force-load chunks. It first calls the target block's normal `useWithoutItem` interaction and falls back to its `MenuProvider` only if the interaction did not consume the action.

Minecraft does not provide one universal way to bypass every modded menu's distance validation. Menus whose own `stillValid` check requires the player to stand nearby may close immediately; some modded menus also depend on extra interaction context. A universal bypass would require per-menu compatibility hooks or mixins and could weaken machine/container security, so this project deliberately leaves each menu's validation intact. Cross-dimension and modded-block behavior should be tested with the target mod before relying on it.

## Item art

A simple 16×16 item texture is included at `src/main/resources/assets/remotelaptop/textures/item/remote_laptop.png`.
