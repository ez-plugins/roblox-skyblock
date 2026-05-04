Skyblock Plugin

This folder contains a simple Skyblock spawn generator plugin for Studio.

Usage:
- Open the "Skyblock" toolbar and click the plugin button.
- Use "Insert Server Script" to add `SkyblockSpawn` to `ServerScriptService` (installer writes several ModuleScripts).
- Use "Create Now (in Studio)" to spawn the Skyblock in your current place for testing (preview mode).

Files:
- `src/plugin.lua`: The plugin UI and controls.
- `server/SkyblockConfig.server.lua`: Configuration (materials, colors, sizes, asset IDs).
- `server/SkyblockModule.server.lua`: Creation and cleanup logic (recommended to leave untouched except for advanced edits).
- `server/SkyblockSpawn.server.lua`: Small launcher script that requires the module on server start.

Customization:
- Prefer editing `server/SkyblockConfig.server.lua` to change materials, colors, and sizing rather than editing the creation logic.

Configuring materials through Studio
- Option A — Edit before installing (recommended for plugin authors):
	1. Open this workspace file `server/SkyblockConfig.server.lua` in your editor.
	2. Change material entries in the `MATERIALS` table. Example: change `Grass = Enum.Material.Grass` to `Grass = Enum.Material.LeafyGrass`.
	3. Save the file and then run the plugin `Insert Server Script` action to install the updated config into your place.

- Option B — Edit the installed ModuleScript in Studio (recommended for game developers testing in-place):
	1. In Roblox Studio open the `Explorer` and locate the installed ModuleScript. By default this will be placed where the plugin installer writes it (e.g. `ServerScriptService` or `ServerStorage` depending on install settings).
	2. Double-click `SkyblockConfig` to open the script editor.
	3. Edit the `MATERIALS` and nested table entries (such as `Transparent` / `Glowing`) using `Enum.Material` values and numeric fields (e.g., `Transparency = 0.5`).
	4. Save (Ctrl+S) and re-run the plugin's Preview or restart the server to apply changes.

Notes & tips
- Do not edit `SkyblockModule.server.lua` unless you need to change generation logic; keep visual/material tweaks in `SkyblockConfig.server.lua`.
- Use the plugin's Preview mode where available to test changes quickly; Preview creates a temporary namespaced instance and does not persist changes.
- When editing `SkyblockConfig` in-place, you may need to re-run the launcher (`SkyblockSpawn`) or restart the server for runtime code to pick up changes.
- Backup your config file before making sweeping changes. If you plan to publish assets (skyboxes, textures), ensure you have valid asset IDs and permissions.

License: Use as you like in your projects.