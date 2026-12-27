# Remote Laptop — complete text source listing

Binary asset `src/main/resources/assets/remotelaptop/textures/item/remote_laptop.png` is included in the project archive.


## `.github/workflows/build.yml`

```yml
name: Build Remote Laptop

on:
  push:
  pull_request:
  workflow_dispatch:

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Java 21
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '21'

      - name: Set up Gradle
        uses: gradle/actions/setup-gradle@v4
        with:
          gradle-version: '8.12'

      - name: Build mod
        run: ./gradlew --no-daemon build

      - name: Upload mod JAR
        uses: actions/upload-artifact@v4
        with:
          name: remote-laptop-1.21.1
          path: build/libs/*.jar
          if-no-files-found: error
```


## `BUILD_STATUS.md`

```md
# Build status for this generated package

The source project and resource JSON files were checked, and packet handlers were adjusted to schedule game-state work through the NeoForge payload context.

A compiled JAR is **not included**. The build was attempted in the generation environment, but Gradle could not be downloaded because DNS/network access to `services.gradle.org` was unavailable. The machine has Java 21 but no installed Gradle distribution or cached NeoForge dependencies. Do not rename this source ZIP to `.jar`.

To produce the installable JAR on a machine with Java 21 and internet access, run:

```sh
./gradlew build
```

The resulting file should appear under `build/libs/` after Gradle completes successfully.
```


## `README.md`

```md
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
```


## `build.gradle`

```gradle
plugins {
    id 'java-library'
    id 'net.neoforged.moddev' version '2.0.151'
}

group = mod_group_id
version = mod_version

base {
    archivesName = mod_id
}

java.toolchain.languageVersion = JavaLanguageVersion.of(21)

neoForge {
    version = project.neo_version

    runs {
        client {
            client()
            systemProperty 'neoforge.enabledGameTestNamespaces', project.mod_id
        }
        server {
            server()
            programArgument '--nogui'
            systemProperty 'neoforge.enabledGameTestNamespaces', project.mod_id
        }
    }

    mods {
        "${mod_id}" {
            sourceSet(sourceSets.main)
        }
    }
}

repositories {
    mavenCentral()
}

processResources {
    var replaceProperties = [
            minecraft_version      : minecraft_version,
            minecraft_version_range: minecraft_version_range,
            neo_version            : neo_version,
            loader_version_range   : loader_version_range,
            mod_id                 : mod_id,
            mod_name               : mod_name,
            mod_license            : mod_license,
            mod_version            : mod_version
    ]
    inputs.properties replaceProperties
    filesMatching(['META-INF/neoforge.mods.toml']) {
        expand replaceProperties
    }
}

tasks.withType(JavaCompile).configureEach {
    options.encoding = 'UTF-8'
}
```


## `gradle/wrapper/gradle-wrapper.properties`

```properties
distributionBase=GRADLE_USER_HOME
distributionPath=wrapper/dists
distributionUrl=https\://services.gradle.org/distributions/gradle-8.12-bin.zip
networkTimeout=10000
validateDistributionUrl=true
zipStoreBase=GRADLE_USER_HOME
zipStorePath=wrapper/dists
```


## `gradle.properties`

```properties
org.gradle.jvmargs=-Xmx2G -Dfile.encoding=UTF-8
org.gradle.daemon=true
org.gradle.parallel=true
org.gradle.caching=true
org.gradle.configuration-cache=true

minecraft_version=1.21.1
minecraft_version_range=[1.21.1]
neo_version=21.1.268
loader_version_range=[1,)

mod_id=remotelaptop
mod_name=Remote Laptop
mod_license=MIT
mod_version=1.0.0
mod_group_id=com.remotelaptop
```


## `gradlew`

```text
#!/bin/sh
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
if command -v gradle >/dev/null 2>&1; then
  exec gradle -p "$APP_HOME" "$@"
fi
VERSION=8.12
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/remote-laptop-gradle-$VERSION"
GRADLE_BIN="$CACHE_DIR/gradle-$VERSION/bin/gradle"
if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$CACHE_DIR"
  ARCHIVE="$CACHE_DIR/gradle-$VERSION-bin.zip"
  echo "Downloading Gradle $VERSION..."
  if command -v curl >/dev/null 2>&1; then
    curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ARCHIVE"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$ARCHIVE" "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip"
  else
    echo "Install Gradle $VERSION or curl/wget to bootstrap the build." >&2
    exit 1
  fi
  unzip -q -o "$ARCHIVE" -d "$CACHE_DIR"
  rm -f "$ARCHIVE"
fi
exec "$GRADLE_BIN" -p "$APP_HOME" "$@"
```


## `gradlew.bat`

```bat
@echo off
where gradle >nul 2>nul
if %ERRORLEVEL% EQU 0 (
  gradle -p "%~dp0" %*
  exit /b %ERRORLEVEL%
)
set VERSION=8.12
set CACHE=%USERPROFILE%\.gradle\wrapper\dists\remote-laptop-gradle-%VERSION%
set GRADLE_BIN=%CACHE%\gradle-%VERSION%\bin\gradle.bat
if not exist "%GRADLE_BIN%" (
  if not exist "%CACHE%" mkdir "%CACHE%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%VERSION%-bin.zip' -OutFile '%CACHE%\gradle.zip'; Expand-Archive -Force '%CACHE%\gradle.zip' '%CACHE%'; Remove-Item '%CACHE%\gradle.zip'"
)
call "%GRADLE_BIN%" -p "%~dp0" %*
```


## `settings.gradle`

```gradle
pluginManagement {
    repositories {
        gradlePluginPortal()
        maven { url = 'https://maven.neoforged.net/releases' }
    }
}

plugins {
    id 'org.gradle.toolchains.foojay-resolver-convention' version '0.9.0'
}

rootProject.name = 'RemoteLaptop'
```


## `src/main/java/com/remotelaptop/RemoteLaptopMod.java`

```java
package com.remotelaptop;

import com.remotelaptop.data.ModDataComponents;
import com.remotelaptop.item.ModItems;
import com.remotelaptop.network.NetworkHandler;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;

@Mod(RemoteLaptopMod.MOD_ID)
public final class RemoteLaptopMod {
    public static final String MOD_ID = "remotelaptop";

    public RemoteLaptopMod(IEventBus modBus) {
        ModItems.ITEMS.register(modBus);
        ModDataComponents.REGISTER.register(modBus);
        modBus.addListener(NetworkHandler::registerPayloads);
    }
}
```


## `src/main/java/com/remotelaptop/client/LaptopScreen.java`

```java
package com.remotelaptop.client;

import com.remotelaptop.data.ModDataComponents;
import com.remotelaptop.data.SavedDevice;
import com.remotelaptop.network.DeleteDevicePayload;
import com.remotelaptop.network.OpenDevicePayload;
import com.remotelaptop.network.RenameDevicePayload;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import net.minecraft.world.item.ItemStack;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.List;

public final class LaptopScreen extends Screen {
    private final int inventorySlot;
    private final List<SavedDevice> devices;
    private int scroll;
    private static final int ROW_HEIGHT = 54;
    private static final int LIST_TOP = 62;
    private static final int LIST_BOTTOM = 258;

    public LaptopScreen(int inventorySlot, ItemStack stack) {
        super(Component.literal("Remote Laptop"));
        this.inventorySlot = inventorySlot;
        this.devices = new ArrayList<>(ModDataComponents.get(stack));
    }

    @Override
    protected void init() {
        clearWidgets();
        int left = Math.max(12, (width - 480) / 2);
        int right = Math.min(width - 12, left + 480);
        int rowWidth = right - left;
        int visible = Math.max(1, (LIST_BOTTOM - LIST_TOP) / ROW_HEIGHT);
        int end = Math.min(devices.size(), scroll + visible);
        for (int index = scroll; index < end; index++) {
            final int deviceIndex = index;
            int y = LIST_TOP + (index - scroll) * ROW_HEIGHT;
            int buttonY = y + 8;
            int deleteX = right - 66;
            int renameX = right - 143;
            int openX = right - 220;
            addRenderableWidget(Button.builder(Component.literal("Open"), button -> {
                PacketDistributor.sendToServer(new OpenDevicePayload(inventorySlot, deviceIndex));
                onClose();
            }).bounds(openX, buttonY, 68, 24).build());
            addRenderableWidget(Button.builder(Component.literal("Rename"), button ->
                    minecraft.setScreen(new RenameDeviceScreen(this, inventorySlot, deviceIndex, devices.get(deviceIndex).name()))
            ).bounds(renameX, buttonY, 68, 24).build());
            addRenderableWidget(Button.builder(Component.literal("Delete"), button -> {
                PacketDistributor.sendToServer(new DeleteDevicePayload(inventorySlot, deviceIndex));
                devices.remove(deviceIndex);
                if (scroll > 0 && scroll >= devices.size()) scroll--;
                rebuildWidgets();
            }).bounds(deleteX, buttonY, 60, 24).build());
        }
        addRenderableWidget(Button.builder(Component.literal("Done"), button -> onClose())
                .bounds(width / 2 - 40, height - 30, 80, 22).build());
    }

    void renameLocally(int index, String name) {
        if (index >= 0 && index < devices.size()) {
            devices.set(index, devices.get(index).withName(name));
            rebuildWidgets();
        }
    }

    @Override
    public void render(GuiGraphics graphics, int mouseX, int mouseY, float partialTick) {
        renderBackground(graphics, mouseX, mouseY, partialTick);
        int left = Math.max(12, (width - 480) / 2);
        int right = Math.min(width - 12, left + 480);
        graphics.fill(left, 12, right, height - 12, 0xFF101722);
        graphics.fill(left, 12, right, 48, 0xFF192536);
        graphics.drawString(font, "REMOTE LAPTOP", left + 14, 24, 0xFFE8F1FF, false);
        graphics.drawString(font, "Saved devices: " + devices.size(), right - 132, 25, 0xFF9FB3C8, false);
        graphics.drawString(font, "DEVICE DIRECTORY", left + 14, 52, 0xFF8FA8C3, false);

        int visible = Math.max(1, (LIST_BOTTOM - LIST_TOP) / ROW_HEIGHT);
        int end = Math.min(devices.size(), scroll + visible);
        for (int index = scroll; index < end; index++) {
            SavedDevice device = devices.get(index);
            int y = LIST_TOP + (index - scroll) * ROW_HEIGHT;
            graphics.fill(left + 10, y, right - 10, y + 46, 0xFF1B2939);
            graphics.drawString(font, trim(device.name(), 24), left + 20, y + 8, 0xFFF0F5FA, false);
            String location = device.dimension() + "  [" + device.x() + ", " + device.y() + ", " + device.z() + "]";
            graphics.drawString(font, trim(location, 48), left + 20, y + 25, 0xFF91A7BE, false);
        }
        if (devices.isEmpty()) {
            graphics.drawCenteredString(font, "No devices saved yet.", width / 2, 132, 0xFFB7C6D8);
            graphics.drawCenteredString(font, "Sneak + right-click a block with this laptop to add it.", width / 2, 148, 0xFF8298B0);
        }
        if (devices.size() > visible) {
            graphics.drawString(font, "Scroll to browse  (" + (scroll + 1) + "-" + end + "/" + devices.size() + ")",
                    left + 14, LIST_BOTTOM + 3, 0xFF8298B0, false);
        }
        super.render(graphics, mouseX, mouseY, partialTick);
    }

    private String trim(String value, int max) {
        return value.length() <= max ? value : value.substring(0, Math.max(0, max - 3)) + "...";
    }

    @Override
    public boolean mouseScrolled(double mouseX, double mouseY, double deltaX, double deltaY) {
        int visible = Math.max(1, (LIST_BOTTOM - LIST_TOP) / ROW_HEIGHT);
        int maxScroll = Math.max(0, devices.size() - visible);
        scroll = Math.max(0, Math.min(maxScroll, scroll - (int) Math.signum(deltaY)));
        rebuildWidgets();
        return true;
    }

    @Override
    public boolean isPauseScreen() {
        return false;
    }
}
```


## `src/main/java/com/remotelaptop/client/RenameDeviceScreen.java`

```java
package com.remotelaptop.client;

import com.remotelaptop.network.RenameDevicePayload;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.components.EditBox;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;
import net.neoforged.neoforge.network.PacketDistributor;

public final class RenameDeviceScreen extends Screen {
    private final LaptopScreen parent;
    private final int inventorySlot;
    private final int deviceIndex;
    private final String originalName;
    private EditBox nameField;

    public RenameDeviceScreen(LaptopScreen parent, int inventorySlot, int deviceIndex, String originalName) {
        super(Component.literal("Rename device"));
        this.parent = parent;
        this.inventorySlot = inventorySlot;
        this.deviceIndex = deviceIndex;
        this.originalName = originalName;
    }

    @Override
    protected void init() {
        int center = width / 2;
        nameField = new EditBox(font, center - 110, height / 2 - 12, 220, 22, Component.literal("Device name"));
        nameField.setMaxLength(32);
        nameField.setValue(originalName);
        addRenderableWidget(nameField);
        setInitialFocus(nameField);
        addRenderableWidget(Button.builder(Component.literal("Save"), button -> save())
                .bounds(center - 108, height / 2 + 24, 102, 22).build());
        addRenderableWidget(Button.builder(Component.literal("Cancel"), button -> minecraft.setScreen(parent))
                .bounds(center + 6, height / 2 + 24, 102, 22).build());
    }

    private void save() {
        String value = nameField.getValue().trim();
        if (value.isEmpty()) value = "Device";
        if (value.length() > 32) value = value.substring(0, 32);
        PacketDistributor.sendToServer(new RenameDevicePayload(inventorySlot, deviceIndex, value));
        parent.renameLocally(deviceIndex, value);
        minecraft.setScreen(parent);
    }

    @Override
    public void render(GuiGraphics graphics, int mouseX, int mouseY, float partialTick) {
        renderBackground(graphics, mouseX, mouseY, partialTick);
        graphics.fill(width / 2 - 140, height / 2 - 62, width / 2 + 140, height / 2 + 62, 0xFF172333);
        graphics.drawCenteredString(font, "RENAME DEVICE", width / 2, height / 2 - 44, 0xFFE8F1FF);
        super.render(graphics, mouseX, mouseY, partialTick);
    }

    @Override
    public boolean keyPressed(int keyCode, int scanCode, int modifiers) {
        if (keyCode == 256) {
            minecraft.setScreen(parent);
            return true;
        }
        if (keyCode == 257 || keyCode == 335) {
            save();
            return true;
        }
        return super.keyPressed(keyCode, scanCode, modifiers);
    }

    @Override
    public boolean isPauseScreen() {
        return false;
    }
}
```


## `src/main/java/com/remotelaptop/data/ModDataComponents.java`

```java
package com.remotelaptop.data;

import com.remotelaptop.RemoteLaptopMod;
import net.minecraft.core.registries.Registries;
import net.minecraft.world.item.ItemStack;
import net.minecraft.core.component.DataComponentType;
import net.neoforged.neoforge.registries.DeferredRegister;
import net.neoforged.neoforge.registries.DeferredHolder;

import java.util.List;

public final class ModDataComponents {
    public static final DeferredRegister.DataComponents REGISTER = DeferredRegister.createDataComponents(
            Registries.DATA_COMPONENT_TYPE, RemoteLaptopMod.MOD_ID);

    public static final DeferredHolder<DataComponentType<?>, DataComponentType<List<SavedDevice>>> SAVED_DEVICES =
            REGISTER.registerComponentType("saved_devices", builder -> builder
                    .persistent(SavedDevice.CODEC.listOf())
                    .networkSynchronized(SavedDevice.STREAM_CODEC.apply(net.minecraft.network.codec.ByteBufCodecs.list(256))));

    private ModDataComponents() {}

    public static List<SavedDevice> get(ItemStack stack) {
        return stack.getOrDefault(SAVED_DEVICES.get(), List.of());
    }
}
```


## `src/main/java/com/remotelaptop/data/SavedDevice.java`

```java
package com.remotelaptop.data;

import com.mojang.serialization.Codec;
import com.mojang.serialization.codecs.RecordCodecBuilder;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.resources.ResourceLocation;

public record SavedDevice(ResourceLocation dimension, int x, int y, int z, String name) {
    public static final Codec<SavedDevice> CODEC = RecordCodecBuilder.create(instance -> instance.group(
            ResourceLocation.CODEC.fieldOf("dimension").forGetter(SavedDevice::dimension),
            Codec.INT.fieldOf("x").forGetter(SavedDevice::x),
            Codec.INT.fieldOf("y").forGetter(SavedDevice::y),
            Codec.INT.fieldOf("z").forGetter(SavedDevice::z),
            Codec.STRING.fieldOf("name").forGetter(SavedDevice::name)
    ).apply(instance, SavedDevice::new));

    public static final StreamCodec<ByteBuf, SavedDevice> STREAM_CODEC = StreamCodec.composite(
            ResourceLocation.STREAM_CODEC, SavedDevice::dimension,
            ByteBufCodecs.VAR_INT, SavedDevice::x,
            ByteBufCodecs.VAR_INT, SavedDevice::y,
            ByteBufCodecs.VAR_INT, SavedDevice::z,
            ByteBufCodecs.STRING_UTF8, SavedDevice::name,
            SavedDevice::new
    );

    public SavedDevice withName(String newName) {
        return new SavedDevice(dimension, x, y, z, newName);
    }
}
```


## `src/main/java/com/remotelaptop/item/ModItems.java`

```java
package com.remotelaptop.item;

import com.remotelaptop.RemoteLaptopMod;
import net.minecraft.world.item.Item;
import net.neoforged.neoforge.registries.DeferredRegister;
import net.neoforged.neoforge.registries.DeferredItem;

public final class ModItems {
    public static final DeferredRegister.Items ITEMS = DeferredRegister.createItems(RemoteLaptopMod.MOD_ID);
    public static final DeferredItem<Item> REMOTE_LAPTOP = ITEMS.registerItem("remote_laptop", RemoteLaptopItem::new,
            new Item.Properties().stacksTo(1));

    private ModItems() {}
}
```


## `src/main/java/com/remotelaptop/item/RemoteLaptopItem.java`

```java
package com.remotelaptop.item;

import com.remotelaptop.data.ModDataComponents;
import com.remotelaptop.data.SavedDevice;
import com.remotelaptop.network.OpenLaptopScreenPayload;
import net.minecraft.core.BlockPos;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.InteractionResultHolder;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.context.UseOnContext;
import net.minecraft.world.level.Level;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.List;

public final class RemoteLaptopItem extends Item {
    public RemoteLaptopItem(Properties properties) {
        super(properties);
    }

    @Override
    public InteractionResult useOn(UseOnContext context) {
        Player player = context.getPlayer();
        Level level = context.getLevel();
        if (player == null || !player.isShiftKeyDown()) {
            return InteractionResult.PASS;
        }
        if (level.isClientSide) {
            return InteractionResult.SUCCESS;
        }

        BlockPos pos = context.getClickedPos().immutable();
        ResourceLocation dimension = level.dimension().location();
        var state = level.getBlockState(pos);
        String defaultName = state.getBlock().getName().getString();
        List<SavedDevice> devices = new ArrayList<>(ModDataComponents.get(context.getItemInHand()));
        boolean exists = devices.stream().anyMatch(device -> device.dimension().equals(dimension)
                && device.x() == pos.getX() && device.y() == pos.getY() && device.z() == pos.getZ());

        if (exists) {
            player.displayClientMessage(Component.literal("Already saved: " + defaultName), true);
        } else if (devices.size() >= 256) {
            player.displayClientMessage(Component.literal("Laptop storage is full (256 devices)."), true);
        } else {
            devices.add(new SavedDevice(dimension, pos.getX(), pos.getY(), pos.getZ(), defaultName));
            context.getItemInHand().set(ModDataComponents.SAVED_DEVICES.get(), List.copyOf(devices));
            player.displayClientMessage(Component.literal("Added: " + defaultName + " at ["
                    + pos.getX() + ", " + pos.getY() + ", " + pos.getZ() + "]"), true);
        }
        return InteractionResult.CONSUME;
    }

    @Override
    public InteractionResultHolder<net.minecraft.world.item.ItemStack> use(Level level, Player player,
                                                                            InteractionHand hand) {
        var stack = player.getItemInHand(hand);
        if (player.isShiftKeyDown()) {
            return InteractionResultHolder.pass(stack);
        }
        if (!level.isClientSide && player instanceof ServerPlayer serverPlayer) {
            int inventorySlot = hand == InteractionHand.OFF_HAND ? -1 : player.getInventory().getSelectedSlot();
            PacketDistributor.sendToPlayer(serverPlayer, new OpenLaptopScreenPayload(inventorySlot));
        }
        return InteractionResultHolder.sidedSuccess(stack, level.isClientSide);
    }
}
```


## `src/main/java/com/remotelaptop/network/ClientNetworkHandler.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.neoforge.network.event.RegisterPayloadHandlersEvent;

@EventBusSubscriber(modid = RemoteLaptopMod.MOD_ID, bus = EventBusSubscriber.Bus.MOD, value = Dist.CLIENT)
public final class ClientNetworkHandler {
    private ClientNetworkHandler() {}

    @SubscribeEvent
    public static void registerPayloads(RegisterPayloadHandlersEvent event) {
        event.registrar("1").playToClient(OpenLaptopScreenPayload.TYPE, OpenLaptopScreenPayload.STREAM_CODEC,
                ClientPayloadHandler::handleOpenScreen);
    }
}
```


## `src/main/java/com/remotelaptop/network/ClientPayloadHandler.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.client.LaptopScreen;
import com.remotelaptop.item.ModItems;
import net.minecraft.client.Minecraft;
import net.minecraft.world.item.ItemStack;
import net.neoforged.neoforge.network.handling.IPayloadContext;

public final class ClientPayloadHandler {
    private ClientPayloadHandler() {}

    public static void handleOpenScreen(OpenLaptopScreenPayload payload, IPayloadContext context) {
        context.enqueueWork(() -> {
            Minecraft minecraft = Minecraft.getInstance();
            if (minecraft.player == null) return;
            ItemStack stack = payload.inventorySlot() == -1
                    ? minecraft.player.getOffhandItem()
                    : (payload.inventorySlot() >= 0 && payload.inventorySlot() < 9
                        ? minecraft.player.getInventory().getItem(payload.inventorySlot()) : ItemStack.EMPTY);
            if (stack.is(ModItems.REMOTE_LAPTOP.get())) {
                minecraft.setScreen(new LaptopScreen(payload.inventorySlot(), stack));
            }
        });
    }
}
```


## `src/main/java/com/remotelaptop/network/DeleteDevicePayload.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

public record DeleteDevicePayload(int inventorySlot, int deviceIndex) implements CustomPacketPayload {
    public static final Type<DeleteDevicePayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(RemoteLaptopMod.MOD_ID, "delete_device"));
    public static final StreamCodec<ByteBuf, DeleteDevicePayload> STREAM_CODEC = StreamCodec.composite(
            ByteBufCodecs.VAR_INT, DeleteDevicePayload::inventorySlot,
            ByteBufCodecs.VAR_INT, DeleteDevicePayload::deviceIndex,
            DeleteDevicePayload::new);
    @Override public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
```


## `src/main/java/com/remotelaptop/network/NetworkHandler.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import net.neoforged.neoforge.network.event.RegisterPayloadHandlersEvent;

public final class NetworkHandler {
    private NetworkHandler() {}

    public static void registerPayloads(RegisterPayloadHandlersEvent event) {
        var registrar = event.registrar("1");
        registrar.playToServer(OpenDevicePayload.TYPE, OpenDevicePayload.STREAM_CODEC, ServerPayloadHandler::handleOpen);
        registrar.playToServer(RenameDevicePayload.TYPE, RenameDevicePayload.STREAM_CODEC, ServerPayloadHandler::handleRename);
        registrar.playToServer(DeleteDevicePayload.TYPE, DeleteDevicePayload.STREAM_CODEC, ServerPayloadHandler::handleDelete);
    }
}
```


## `src/main/java/com/remotelaptop/network/OpenDevicePayload.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

public record OpenDevicePayload(int inventorySlot, int deviceIndex) implements CustomPacketPayload {
    public static final Type<OpenDevicePayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(RemoteLaptopMod.MOD_ID, "open_device"));
    public static final StreamCodec<ByteBuf, OpenDevicePayload> STREAM_CODEC = StreamCodec.composite(
            ByteBufCodecs.VAR_INT, OpenDevicePayload::inventorySlot,
            ByteBufCodecs.VAR_INT, OpenDevicePayload::deviceIndex,
            OpenDevicePayload::new);
    @Override public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
```


## `src/main/java/com/remotelaptop/network/OpenLaptopScreenPayload.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

public record OpenLaptopScreenPayload(int inventorySlot) implements CustomPacketPayload {
    public static final Type<OpenLaptopScreenPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(RemoteLaptopMod.MOD_ID, "open_laptop_screen"));
    public static final StreamCodec<ByteBuf, OpenLaptopScreenPayload> STREAM_CODEC = StreamCodec.composite(
            ByteBufCodecs.VAR_INT, OpenLaptopScreenPayload::inventorySlot, OpenLaptopScreenPayload::new);
    @Override public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
```


## `src/main/java/com/remotelaptop/network/RenameDevicePayload.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.RemoteLaptopMod;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.ByteBufCodecs;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

public record RenameDevicePayload(int inventorySlot, int deviceIndex, String name) implements CustomPacketPayload {
    public static final Type<RenameDevicePayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(RemoteLaptopMod.MOD_ID, "rename_device"));
    public static final StreamCodec<ByteBuf, RenameDevicePayload> STREAM_CODEC = StreamCodec.composite(
            ByteBufCodecs.VAR_INT, RenameDevicePayload::inventorySlot,
            ByteBufCodecs.VAR_INT, RenameDevicePayload::deviceIndex,
            ByteBufCodecs.stringUtf8(64), RenameDevicePayload::name,
            RenameDevicePayload::new);
    @Override public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
```


## `src/main/java/com/remotelaptop/network/ServerPayloadHandler.java`

```java
package com.remotelaptop.network;

import com.remotelaptop.data.ModDataComponents;
import com.remotelaptop.data.SavedDevice;
import com.remotelaptop.item.ModItems;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.player.Inventory;
import net.minecraft.world.inventory.MenuProvider;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.BlockHitResult;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.List;

public final class ServerPayloadHandler {
    private ServerPayloadHandler() {}

    private static ItemStack laptop(ServerPlayer player, int slot) {
        ItemStack stack;
        if (slot == -1) {
            stack = player.getOffhandItem();
        } else if (slot >= 0 && slot < 9) {
            stack = player.getInventory().getItem(slot);
        } else {
            return ItemStack.EMPTY;
        }
        return stack.is(ModItems.REMOTE_LAPTOP.get()) ? stack : ItemStack.EMPTY;
    }

    public static void handleOpen(OpenDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        context.enqueueWork(() -> handleOpenOnServer(payload, context));
    }

    private static void handleOpenOnServer(OpenDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        if (!(context.player() instanceof ServerPlayer player)) return;
        ItemStack stack = laptop(player, payload.inventorySlot());
        List<SavedDevice> devices = ModDataComponents.get(stack);
        if (stack.isEmpty() || payload.deviceIndex() < 0 || payload.deviceIndex() >= devices.size()) return;
        SavedDevice device = devices.get(payload.deviceIndex());
        ResourceKey<Level> dimension = ResourceKey.create(net.minecraft.core.registries.Registries.DIMENSION, device.dimension());
        Level targetLevel = player.getServer().getLevel(dimension);
        if (targetLevel == null) {
            player.displayClientMessage(Component.literal("Dimension is unavailable."), true);
            return;
        }
        BlockPos pos = new BlockPos(device.x(), device.y(), device.z());
        if (!targetLevel.hasChunkAt(pos)) {
            player.displayClientMessage(Component.literal("Chunk is not loaded!"), true);
            return;
        }
        var state = targetLevel.getBlockState(pos);
        if (state.isAir()) {
            player.displayClientMessage(Component.literal("Saved device no longer exists."), true);
            return;
        }

        BlockHitResult hit = new BlockHitResult(Vec3.atCenterOf(pos), Direction.UP, pos, false);
        InteractionResult result = state.useWithoutItem(targetLevel, pos, player, hit);
        if (result.consumesAction()) return;

        MenuProvider provider = state.getMenuProvider(targetLevel, pos);
        if (provider != null) {
            player.openMenu(provider);
        } else {
            player.displayClientMessage(Component.literal("This block does not provide a remotely openable menu."), true);
        }
    }

    public static void handleRename(RenameDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        context.enqueueWork(() -> handleRenameOnServer(payload, context));
    }

    private static void handleRenameOnServer(RenameDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        if (!(context.player() instanceof ServerPlayer player)) return;
        ItemStack stack = laptop(player, payload.inventorySlot());
        if (stack.isEmpty()) return;
        List<SavedDevice> old = ModDataComponents.get(stack);
        int index = payload.deviceIndex();
        if (index < 0 || index >= old.size()) return;
        String name = payload.name().replaceAll("[\\p{Cntrl}]", "").trim();
        if (name.isEmpty()) name = "Device";
        if (name.length() > 32) name = name.substring(0, 32);
        List<SavedDevice> updated = new ArrayList<>(old);
        updated.set(index, updated.get(index).withName(name));
        stack.set(ModDataComponents.SAVED_DEVICES.get(), List.copyOf(updated));
        player.getInventory().setChanged();
        player.displayClientMessage(Component.literal("Renamed device to: " + name), true);
    }

    public static void handleDelete(DeleteDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        context.enqueueWork(() -> handleDeleteOnServer(payload, context));
    }

    private static void handleDeleteOnServer(DeleteDevicePayload payload, net.neoforged.neoforge.network.handling.IPayloadContext context) {
        if (!(context.player() instanceof ServerPlayer player)) return;
        ItemStack stack = laptop(player, payload.inventorySlot());
        if (stack.isEmpty()) return;
        List<SavedDevice> old = ModDataComponents.get(stack);
        int index = payload.deviceIndex();
        if (index < 0 || index >= old.size()) return;
        List<SavedDevice> updated = new ArrayList<>(old);
        updated.remove(index);
        if (updated.isEmpty()) stack.remove(ModDataComponents.SAVED_DEVICES.get());
        else stack.set(ModDataComponents.SAVED_DEVICES.get(), List.copyOf(updated));
        player.getInventory().setChanged();
        player.displayClientMessage(Component.literal("Device deleted."), true);
    }
}
```


## `src/main/resources/META-INF/neoforge.mods.toml`

```toml
modLoader="javafml"
loaderVersion="${loader_version_range}"
license="${mod_license}"

[[mods]]
modId="${mod_id}"
version="${mod_version}"
displayName="${mod_name}"
authors="Remote Laptop Team"
description='''A handheld laptop for saving blocks and remotely requesting their menus.'''

[[dependencies.${mod_id}]]
modId="neoforge"
type="required"
versionRange="[${neo_version},)"
ordering="NONE"
side="BOTH"

[[dependencies.${mod_id}]]
modId="minecraft"
type="required"
versionRange="${minecraft_version_range}"
ordering="NONE"
side="BOTH"
```


## `src/main/resources/assets/remotelaptop/lang/en_us.json`

```json
{
  "item.remotelaptop.remote_laptop": "Remote Laptop"
}
```


## `src/main/resources/assets/remotelaptop/models/item/remote_laptop.json`

```json
{
  "parent": "minecraft:item/generated",
  "textures": {
    "layer0": "remotelaptop:item/remote_laptop"
  }
}
```


## `src/main/resources/data/remotelaptop/recipe/remote_laptop.json`

```json
{
  "type": "minecraft:crafting_shaped",
  "category": "equipment",
  "pattern": [
    "IGI",
    "RBR",
    " I "
  ],
  "key": {
    "I": { "item": "minecraft:iron_ingot" },
    "G": { "item": "minecraft:glass_pane" },
    "R": { "item": "minecraft:redstone" },
    "B": { "item": "minecraft:stone_button" }
  },
  "result": {
    "id": "remotelaptop:remote_laptop",
    "count": 1
  }
}
```


## `src/main/resources/pack.mcmeta`

```mcmeta
{
  "pack": {
    "pack_format": 34,
    "description": "Remote Laptop resources"
  }
}
```
