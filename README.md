# Mari0 AE — Legendary Edition Mod

**Legendary Edition** is a community-made expansion and modification for **Mari0 AE**, created by **LukeManiac**.

The project expands Mari0 AE with new gameplay systems, playable characters, enemies, Course Maker content, visual effects, shaders, sounds, languages, loading presentation, controller support, and a wide range of gameplay and quality-of-life changes.

> **Compatibility:** Mari0 AE v13.2 with LÖVE 11.5.

---

# 📖 Contents

* [About](#about)
* [What's New](#whats-new)
* [Initial Release](#initial-release)
* [Nitpicks](#nitpicks)
* [Changelog](#changelog)
* [Requirements](#requirements)
* [Installation](#installation)
  * [Option 1: Using the .exe File](#option-1-using-the-exe-file)
  * [Option 2: Using the .love File](#option-2-using-the-love-file)

* [Features](#features)
  * [Gameplay](#gameplay)
  * [Course Maker](#course-maker)
  * [Loading and Presentation](#loading-and-presentation)

* [Development Environment](#development-environment)
* [Credits](#credits)
* [Contributing](#contributing)
* [AI Policy](#ai-policy)
* [Disclaimer](#disclaimer)

---

# About

Legendary Edition is designed as an expanded version of Mari0 AE, building upon its existing gameplay and systems while introducing additional content and refinements.

The project is primarily written in **Lua** and uses **LÖVE 11.5**.

The project covers a broad range of Mari0 AE systems, including:

* Player movement and physics
* Characters
* Enemies
* Power-ups
* Course Maker
* Menus
* Loading presentation
* Shaders
* Audio
* Languages

---

# What's New?

* ⌨️ Fixed a crash when holding Backspace or another repeating key in a GUI entry (see v1.9.5)
* ⏮️ Hold **Ctrl** and **Shift** in the pause menu and **start over from checkpoint** smoothly turns into **start over**, which takes you back to the very beginning of the course (see v1.9.4)
* ⏸️ New **easy pause buffer inputs** setting, and with **SMBX2-styled size change animation** Rival Rumble Royale power-ups no longer stop you and the world keeps moving after everyone's dead (see v1.9.4)
* 🔀 On-off switch colours no longer reset when you die or change level: they only start off again in a new game, and a continued save keeps its colours (see v1.9.4)
* 🚩 On-off switch colours now start off after a death and on every new level, only your latest checkpoint flag stays on, mappack selection follows the input you used last, the unsaved changes warning, error window and dialog box are liquid glass, and fire and tail attacks finish before a pipe, door or vine takes you (see v1.9.3)
* 🙃 With purple gel gravity, block hits, enemy stomps and custom enemy kill sides now turn with you, and holding jump onto a gel ceiling works (see v1.9.2)
* 🎵 Music changers have a new **top priority** checkbox: a top priority one that's on plays over everything else in the music priority, and it works for custom enemies too (see v1.9.2)
* 🧱 With **Respawn where you died** off, the pause menu stacks **start over**, **accessibility** and **skip course**; camera setting changes show while paused; **skip course** freezes the game while fading; keyboard and joystick are off during the warp fade (see v1.9.1)
* 🎨 Six new shaders: **Amber Terminal**, **Dream Warp**, **Golden Hour**, **LCD Grid**, **Pencil Sketch**, and **Solarize** (see **New Shaders** under v1.9.0)
* 🧭 The options menu's tab dropdown is now a row of icon buttons for **controls**, **skins**, **misc.**, **cheats** and **accessibility**, so any tab is one click away (see **Icon Tabs** under v1.8.0)
* 🛠️ The level editor's tabs and subtabs are icon buttons too (see **Icon Tabs in the Editor** under v1.8.0)
* 💧 Tab names and accessibility descriptions now pop up like drops of liquid glass, on real springs (see **Liquid Jelly Tooltips** under v1.8.0)
* 🪟 The mappack menu sits on a liquid glass panel, like the other menus, in place of the see-through black boxes (see **Glass Mappack Menu** under v1.8.0)
* 💬 The dialog box and its speaker tag are liquid glass too, in place of the see-through black box with a white outline (see **Glass Dialog Box** under v1.8.0)
* 🎬 The intro now plays over endless, randomly made 3D motion graphics (see **Intro Motion Graphics** under v1.8.0)
* 🔍 Liquid glass is clear now: no blur, but shaded like real glass, with a lit curved edge that bends what's behind it, splits its colours along the sides and corners (the same red and blue offset as the separator shader, `seperator.frag`) and bends harder in the corners (see **Clear Liquid Glass** and **Liquid Glass Edges** under v1.8.0). `guiglass.blur` brings the frosted look back
* 🫧 The Android touch buttons are now liquid glass, like the rest of the GUI: they blur what's behind them, squash and wobble when pressed, and turn white while they're on
* 🪟 Online play, the lobby, the options menu, utils and the Course Maker's tool descriptions sit on liquid glass windows instead of see-through black boxes
* 🧊 With **Reduce transparency**, panes are drawn at 150 of 255 opacity instead of fully opaque
* 🖼️ A mappack's custom HUD that replaces the default one (`replacedefault`, on by default) now hides all of the default HUD, including the collectables, keys, health and neurotoxin timer
* ❓ Custom HUD elements can be shown only when their `if` rows pass, with equal, not equal, greater, less, greater/equal, less/equal, exists and not exists, joined with `and` and `or`
* 📐 Custom HUD if value and compare inputs match the main value field width; if rows can be grouped with `(` / `)` tokens (Course Maker **(** / **)** buttons: left click steps the count up with no upper limit, right click steps it down and does nothing at 0, Ctrl+right click clears it to 0), and both offset rows and if rows can be rearranged with ↑ / ↓
* 🖥️ The custom HUD Course Maker tab has two modes. It starts in creator mode, where the element editor fills the whole frame and the bottom bar has **save hud** and **local asset**. **preview hud** at the bottom right switches to preview mode, which replaces the editor with a big live preview, puts **hide default hud** above it, and swaps **save hud** and **local asset** for **open folder** and **refresh data**. The same button (now **edit hud**) switches back
* 🔢 Custom HUD if rows' bracket buttons grow to show their count: an open bracket shows it on its right (`(2`), and a close bracket on its left (`2)`). The row's fields move along so nothing overlaps
* ↔️ The custom HUD editor's sideways scrollbar now stays inside the editor's frame, along its bottom edge, and its handle no longer keeps a stale size after switching modes
* 🫧 A custom HUD group's shape eases to its new size when one of its elements starts or stops showing, and the rounded shape's corner radius can be set
* 🎞️ Each custom HUD group can turn that easing off with `"animated": false` (the Course Maker's **animated shape** checkbox), so its shape snaps to its new size and shows or goes away at once
* 🌐 Better English now has its own wording for every string, instead of falling back to English for the 64 it didn't have
* 🎬 Replaced the intro graphic with the author's name (`authorname` in `variables.lua`), which scales in using a random motion curve
* 🌈 Intro text is now drawn per character with an oscillating colour based on `authorcolour`, offset by character index
* ⏭️ New `skipintro` nitpick, which skips the intro completely
* 🚫 Removed intro skipping and the intro fade-out; the intro now always plays to the end of its sound before transitioning to the menu
* 〰️ Strengthened the `drift_pull`, `arch`, `tidal`, `dip`, `crest` and `hook` motion curves, which were previously almost indistinguishable from linear
* 🧭 Toggleable player coordinate display with F9 and `showplayercoords`
* 🐛 In-game hitbox debugging outside the editor
* 📢 Loading overlays for specific game operations
* ⚡ Removed the intentional one-second pre-intro loading delay
* ✨ Change shaders while playing
* 🦖 Improved Yoshi walk animation, thanks to WilliamFrog
* 🎞️ Improved animation number display with `LCtrl+0` and `viewanimationnumbers`
* 🗂️ Optional removal of the mappack's `editor` folder previews with `noeditorpreviews`
* 🧹 Removed obsolete nitpicks including `FamilyFriendly` and `fourbythree`
* ⏸️ Custom pause menu animations
* 🔊 Optimised sound loading with the new `newsound` function
* 🎵 New and improved sound effects
  * `intro.ogg`
  * `key.ogg`
  * `keyopen.ogg`
  * `oneup.ogg`
  * `fireball.ogg`
  * `raccoonswing.ogg`
  * `boomerang.ogg`
  * `freeze.ogg`
  * `iceball.ogg`
  * `iceballhit.ogg`
  * `iceblockbreak.ogg`
  * `melt.ogg`
  * `helmet.ogg`
  * `helmetspike.ogg`
  * `helmetremove.ogg`
  * `magic.ogg`
  * `raccoonplane.ogg`
  * `dialog.ogg`
  * `beep.ogg`
  * `drybonesshell.ogg`
  * `error.ogg`

Vertical camera seeking has also been reduced to help prevent the player from being left off-screen when attempting to camera-seek vertically.

**The rest of the Lua files have also been tweaked and improved**, meaning the changes are not limited to the systems listed above.

---

# Initial Release

The first release of **Legendary Edition**, a community-made expansion and modification for **Mari0 AE** by **LukeManiac**.

### 🧩 New Features

* You can now set a numerical value for the player's walking animation.
* You can open `nofunallowed` mappacks by opening the editor while holding **LCtrl+LShift**.
* Added the `showtime` nitpick, which displays the current time. It can be toggled with **F7**.
* Added the `showbattery` nitpick, which displays the battery status. It can be toggled with **F8**.
* Added the `nocustomenemybg` attribute for custom enemies.
* Custom enemies using `nocustomenemybg` no longer display the red fill rectangle behind them.
* This can be useful for custom enemies that work like, or use, a built-in entity.
* The feature only applies to custom enemies. It does not affect built-in enemies, as the functionality is handled within the `game.lua` condition checking `tablecontains(customenemies, tilenumber)`.
* Daily challenges use built-in graphics and sounds unless the selected mappack has `overridegraphics` or `overridesounds` active, respectively. The legacy `overrideassets` setting enables both.
* Added the `infinitefireballs` nitpick, which removes the limit on active fireballs, hammers, superballs, iceballs, boomerangs, and custom powerup projectiles.
* Added four keybind slots for each control, so keyboard and controller inputs can be mixed and matched.
* Maximised controller support, including joystick buttons, hats, and axes.
* Press **F6** on a selected keybind to reset that binding. Player 1 restores the default input; players 2–4 copy the same binding from the previous player on the current keybind page. A notice appears if **F6** is pressed in the controls menu while no keybind is selected.
* **Ctrl+F6** still resets, clears, or copies the full keybind page for the current player, matching the previous behaviour.
* The controls tooltip switches when **Ctrl** is held: without **Ctrl** it describes single-keybind **F6** reset (or copy-from-previous-player for players 2–4); with **Ctrl** it describes the full-page **Ctrl+F6** action.
* Each keybind page has its own mouse setting: `mouseowner` for page 1, `mouseowner2` for page 2, `mouseowner3` for page 3, and `mouseowner4` for page 4. The "uses the mouse" checkbox applies to the page you are editing. Aim and portal binds remain hidden on a page when that page's mouse owner is the selected player.
* These controls changes apply in both the options Controls tab and the pause menu controls popup.
* The game doesn't require you to press escape to pause the game, it now uses player-dependent controls.
* Added a new "Generate Nitpicks File" button to the menu's misc tab.
* Added animations for confirmations in editor, and a three-stage warning to confirm resetting all settings.
* Added downscaling for viewports (may look funny when window scale is 3).
* Luigi is no longer a basic recolour of Mario. He now has his own unique sprites.
* Added the poncho and aviator hats from Super Mario Odyssey.
* Pause menu and prompts are now scaled instead of scissored.
* You can now change controls midgame.
* Added custom categories for custom enemies. Set donotcategoriseenemyfolders to true to disable enemies being categorised by folders.
* Saving the game via pause menu no longer quits to menu.
* Added the mappack `disabletransition` setting, which instantly completes transitions between maps during gameplay. It can be managed in the Course Maker with the **Skip trans.** setting. Editor transitions, including transitions while testing a course, remain enabled.
* Tanooki Mario enters statue mode when you press **Run** while holding **Down**. Release **Run** to exit statue mode.
* The editor panels fade in while zooming in when opened, and fade out while zooming out when closed. Each transition lasts half a second and uses a random motion curve.
* New nitpick `displayhiddenenemiesinspawner`, you already know what it does. Use with caution!
* New nitpick `completelycenteredcamera`. This nitpick makes the camera rigidly centered on the furthest player.
* New nitpick `modernmultiplayercamera`. This nitpick makes the camera concentrate on the average distance of all players. If they all go offscreen, the game focuses on the furthest player. Instead of rigidly setting camera position, the game interpolates it. The interpolation is executed when someone dies too.
* New nitpick `splitscreenmultiplayer`. THIS IS THE BEST FEATURE I APPROVE IN GAMING! YOU GET SPLITSCREEN GAMING INSTEAD OF ONE DAMN SCREEN! Want a wider viewrange? Turn on the `horizontalsplitscreenviewports` nitpick.
* Multiplayer warp handling is now akin to from Super Mario Maker 2.
* If a player enters a pipe/door that leads to a different map, all players have to enter that assigned pipe/door. Other warping objects are blocked.
* Added a music priority function. Priority list (starting with top priority): `[Mega Mushroom, Starman, P-Switch]`.
* Splitscreen is now an lua.
* Added transitions for changing scenes (exiting intro, toggling editor mode, selecting mappack, entering different maps, etc.)
* If a player loses its wearable, the wearable will roll backwards.
* The world selection cursor is now animated.
* Added a log dumping system (alesans_entities/logs).
* If you attempt to index a nil value using setframe, it'll print `Failed to get " .. arg .. " from nil quadgroup.`.
* You can now force dump logs using **LCtrl+LShift+L**.
* The controls and cheats menu use the new GUI.
* The volume setting is now an actual slider.
* The misc. menu is now replaced with dropdowns, checkboxes, and buttons, where appropriate.
* Added a shared GUI animation system. Every GUI animation lasts 0.25 seconds and picks a random motion curve each time it starts.
* Checkboxes pop up slightly when hovered and bounce back in when toggled.
* Buttons grow slightly when hovered, their border colour fades toward the highlight colour, and they zoom in and back out when pressed.
* Dropdown lists now animate open and close instead of appearing instantly. The list is clipped to the revealed part and slides along with the animation.
* The scroll factor sliders in the Course Maker now push-zoom when you press them and retract when you let go, like buttons.
* The intro text, pause menu, and prompts now scale in using a random motion curve.
* Checkboxes use a tickmark now.
* One player's death only plays the death sting, unless that's the last player standing.
* Added daily challenge fanfares.
* The editor now supports horizontal object scrolling.
* When you scroll through objects in the editor, the ones adjacent to your selection appear smaller the farther they are from it.
* The game now uses my favourite Super Mario Bros. remaster's audio: Super Mario Bros. Deluxe.
* Added new shaders:
  * Anamorphic: Cinema lens look with 2.39 bars, a teal-and-orange grade, horizontal streaks from bright pixels and fine grain.
  * Bullet Time: Cold, desaturated slow-motion grade with a radial zoom smear and a dark vignette.
  * Cyberpunk: Night City grade: teal shadows, hot pink and yellow highlights, neon bloom, lens colour fringing and a rare glitch where a few bands of the picture tear sideways for a third of a second.
  * Dragan: Crushed portrait grade that sharpens, then overlays a high-pass layer for hard contrast.
  * Dreamy Glow: Soft bloom that blurs bright areas outward and adds them back, with a light pastel lift.
  * Drunk: The screen sways and breathes, with layered double vision and a slow wave rolling up the picture.
  * Dune: Arrakis grade: the picture becomes a single burnt-orange gradient from deep brown shadows to pale sand highlights, with a hazy lifted black, soft bloom, a slow heat ripple and windblown sand streaks.
  * FlipX: Flips the whole picture mirroring it left to right. Up and down stay the same, so the controls still feel normal.
  * FlipY: Flips the whole picture mirroring it top to bottom. Left and right stay the same, so the controls still feel normal.
  * Gameboy: Four-shade green LCD look with Bayer dither, snapped to the pixel grid, plus a faint LCD grid.
  * Glitch: Mild tearing and colour split, plus vivid random squares that jump to a new layout every frame burst.
  * Heat Haze: Rising shimmer that strengthens toward the bottom, with a warm grade and a pulsing ember glow.
  * Hologram: Holoprojector look with a cyan cast, rolling scan bands, horizontal jitter and a little RGB split.
  * Hotline: Hotline Miami trip: the whole screen sways, zooms on a ~130bpm beat, splits its colours on every hit and floods with shifting pink and cyan neon over boosted saturation and contrast.
  * Lightning: Rare full-frame storm flashes, a jagged bolt down the screen, and a small UV kick on each strike.
  * Limbo: Soft grey silhouettes in a cold fog: heavy shadows, light falling from above, ground mist, strong film grain and a dark vignette.
  * Matrix: Digital rain over a green grade, with the head, trail and glyphs scrolling at the display rate.
  * Neon-chase: Wet neon night with teal shadows, magenta highlights, pixel rain and a few anamorphic bokeh specks.
  * Old-film: Sepia silent-movie look with gate weave, lamp flicker, grain, vignette, scratches and dust.
  * Pip-Boy: Fallout terminal: bulging green phosphor tube with rounded black corners, banded tones, heavy scanlines, a slow rolling refresh band, glow and flicker.
  * Pixel Grain: Posterises each channel to a few courses and hides the banding with ordered Bayer dither.
  * Poison: Sickly grade with a slow pulse and pixel bubbles rising through the frame.
  * Posterize: Photoshop-style posterize, splitting each 8-bit channel into equal tone ranges.
  * Sin City: Crushed blacks, blown whites and one colour left alive: red. Everything else is pushed to hard black and white, with a faint halo around the brights, film grain and a heavy vignette.
  * Snowfall: Three layers of pixel-sized flakes drifting down at different speeds over a cold blue grade.
  * Terminator: T-800 vision: everything goes red, with scanlines, a sweeping scan bar, corner brackets and a column of jumping readout bars down the left side.
  * Thermal: Brightness mapped from cold black-blue through purple, red and orange to hot yellow-white, plus sensor noise.
  * Tilt Shift: Toy-world look; the middle band stays sharp while the top and bottom blur, with extra saturation.
  * Tron: Tron: Legacy look. The picture drops to near black, edges light up as glowing neon lines (cyan, or orange on warm colours) and a faint circuit grid pulses across the dark areas.
  * Underwater: Wave distortion, a deep blue-green tint, depth fade and drifting caustic light.
  * Vaporwave: Brightness mapped onto a navy-to-pink gradient, blended back in, with chromatic offset and scanlines.
  * VHS: Worn tape look with colour bleed, line jitter, a rolling tracking band, tape noise and soft scanlines.
* Resizable window scale is now set to 4.
* Fixed canvas size retrieval crashes.
* Added hidden options to the editor settings menu:
  * The camera can now be set to "forward only".
  * The coin limit can now be toggled.
  * You can now use only one-time save files (aka suspend files).
  * **Note:** You will be warned for using the features mentioned as it *could* ruin your mappack gameplay.

### 🐛 Bug Fixes

* Fixed keyboard navigation in the controls menu so the Pause binding is reachable when moving through controls with mouse aiming on or off.
* Fixed music getting stuck on a paused intro after quitting to the menu. The next song now plays without needing to pause the game.
* Fixed the minimap toggle so opening and closing the minimap animates its visibility without incorrectly animating the editor panel.
* Fixed an issue where the rightclick menu was unable to interact with.
* Fixed the rising water graphic glitch.
* Fixed a confusing mechanic where autodelete-able enemies would instantly vanish when a player died in multiplayer splitscreen.
* Fixed an issue where game saving would sometimes be counted as successful, even if it doesn't save successfully.
* Fixed editor scrolling staying blocked after renaming a saved object and closing the editor.
* Course screens now fade to black before loading the next map.
* Selecting a map in the editor now fades the full screen to black before loading.
* Pipe entries without a matching exit marker now use a vignette transition centered on the player's spawn animation.
* Course music now resumes when fast star music ends.
* Objects marked for instant deletion are removed immediately.
* Enemies with `xrelativetocamera` and/or `yrelativetocamera` now stick perfectly to the camera each frame. Both their graphic and hitbox stay at the specified camera-relative position without lag.
* Fixed a bug that let Mario midair-jump after bouncing off an enemy while wearing a Goomba shoe, stiletto, or dry bones shell.
* Fixed an issue where camera boundaries aren't respected in splitscreen viewports.
* Onscreen object detection is now fixed for splitscreen viewports.
* If a character shrinks to super form while ducking, the offsetY and quadcenterY is now fixed to its ducking offsetY and quadcenterY.
* Fixed the game crashing when block was hit while airborne and with speedx if you were specifically playing as Sonic.
* Invincibility timers have been tweaked. If you killed an enemy as Sonic, you won't be stuck on your invincibility animation.
* If you die, all music will be stopped every frame.
* Fixed the issue with screenshake which would only affect the HUD or the screen borders.
* Fixed intro text drawing inconsistency when the window was maximised.
* Fixed crash when downloading DLC.
* Fixed a bug with custom power-ups in mappacks that use Super Mario Maker physics.
* If you pick up two custom power-ups that have custom colours and the `fireenemy` property, then take damage, you now shrink to Big Mario as expected.
* You no longer keep the custom colours or the `fireenemy` property from the power-up you had before.
* Fixed enemies not showing their roll animation when killed in mappacks that use Super Mario Maker physics.
* The roll animation now plays even when `dropshadow` is turned off.
* Fixed Toad's off-palette running arms in his cape graphics.
* **THE GAME FINALLY DOESN'T CRASH WHEN RENDERING A SCISSORED OBJECT WITH SHADERS ENABLED! THIS IS A MOMENT IN HISTORY!**
* Fixed some iceball and ice block sound logic.
* Something was up with Mario's colourables so I fixed it.

### ✨ Improvements

* Yoshi now faces the same direction as the player.
* Changed the invincibility blinking animation so it is partially akin to the animation in the **New Super Mario Bros.** series.
* Quick testing from the Course Maker plays the last half of the invincibility animation.
* Compressed the logic for handling dropdowns.
* Fixed an issue where the overlay wouldn't render when using your mouse.
* Improved Yoshi's walk cycle animation, thanks to WilliamFrog.
* Added a loading overlay that is displayed while save data is being loaded.
* Added a saving overlay that is displayed while game data is being saved.
* Improved the visual presentation and feedback during save-data operations.
* Added more loading messages to expand the loading presentation.
* Animation number debugging now requires pressing **LCtrl+0**.
* Moved **Pause** into the always-visible controls list. **Aim X**, **Aim Y**, **Portal 1**, and **Portal 2** remain available when the selected player does not use the mouse.
* In splitscreen multiplayer, player coordinate labels appear only in that player's viewport.
* Running into a horizontal autoscroll border resets your animation to idle if you're grounded. It sets your speedx to 0 regardless.
* As soon as you enter the water or fall while underwater, your animation frame and progress resets.
* Underwater checking is executed per frame even when you are climbing on a vine or fence.
* Ditching a wearable now dismounts instead of kills it.
* Changing hat now saves the game.
* When your raccoon/tanooki wag animation finishes, your animation resets to jumping, or falling if you have fallframes active.
* Mounting Yoshi resets the tongue state.
* If you land on the ground while raccoon/tanooki and your speedx is less than 8.9 or your animation state isn't "running", it's disabled.
* The raccoon flying animation only plays when you press jump.
* Holding jump no longer flies you up, you now have to press jump to fly upwards like in Super Mario Bros. 3.
* Mario can now turn around in midair while wearing a Goomba shoe, stiletto, or dry bones shell, without changing ground turning behaviour.
* Map-load animations now execute immediately when the map loads.
* GUI objects cannot be hovered while the editor panels are closed or animating, and editor tooltip timers reset when the panel view is toggled or unavailable.
* The selected tile or enemy preview remains visible behind the editor panels during their animation, with its opacity fading in the opposite direction to the panels.
* With `completelycenteredcamera` enabled, the camera now interpolates when a player dies. With `completelycenteredcamera` or `modernmultiplayercamera` enabled, it also interpolates when a player moves through a portal.
* Off-screen player markbases now show an expanded viewrange and nearby entities.
* With `completelycenteredcamera` or `modernmultiplayercamera` enabled, player teleportation executed by custom enemies or animation `setxsety` actions now use the same camera interpolation as portal travel.
* Overlay rendering is now better as shaders are applied on it.
* Rigid camera centering now tracks uncrouched hitboxes.
* Sped up the pause menu animation.
* Vertical scrolling is no longer dependent on the x-furthest player.
* Sometimes, flying as a bunny could keep your sprite on jumping because of `self.falling and self.speedy >= 0` so it's been changed to `self.falling and self.speedy > 0`.
* If the character has fall frames and was fluttering as Raccoon/Tanooki Mario, it would use the fall frames instead of jump frames.
* Added an icon to the `.exe` using rcedit.
* The enemy death roll animation only plays when the mappack uses Super Mario Maker physics **and** drop shadow.
* Pausing the game resets the selected option state.
* Changing controls, player skins, or any misc settings (scale, letterbox, shader, volume, vsync, or mappack folder) will now save the game immediately.
* Releasing the **Left**, **Right**, **A**, or **D** keys while changing player skin colours or portal hues now saves the game.
* WASD support has been enabled for changing skin colours and portal hues.
* The default mappack folder is now set to `alesans_entities`.
* Entering a pipe or door now unducks your character.
* Entering vertical pipes now keeps your animation on idle.
* You now exit the pipe faster when travelling to a different subzone.
* The pipe sound now plays when you exit the pipe too.
* If the player stomps off an enemy without having jumped beforehand, the animation state is now maintained only if the jump button isn't held or the mappack doesn't use Super Mario Maker physics.

### ❌ Removals

* Removed the annoying `"pipe not found"` spam that could repeatedly appear during character debugging.
* The dropdown arrow and the checkbox are now drawn with LÖVE's native graphics instead of image files.

**Note:** The four-keybind system remains compatible with original Mari0 AE save data and does not negatively affect it. Running Mari0 AE may remove the secondary, tertiary, and quaternary keybinds from your save data so make sure to backup your data. Since v1.4.0, Legendary Edition keeps a backup of its own settings and puts them back after Mari0 AE (see **Settings Backup** under v1.4.0).

**Mod Production Note:** These changes were made with Claude, Grok, and GitHub Copilot.

---

# Nitpicks

Set nitpicks in `alesans_entities/nitpicks.json`. Some of them are also settings in the accessibility menu (see **Accessibility** under v1.4.0): there, the nitpick is only where the setting starts. Most are boolean options: use `true` to enable them. Settings assigned directly from the JSON keep their supplied value; an omitted setting is `nil`. `letterbox` is applied whenever its key exists, including when set to `false`. `dpifix` accepts `true` (use a scale factor of 2) or a number (use that scale factor). `androidversion` is copied into the Android setting when truthy. `persistenteditortools` is enabled by default when the file exists, and only the explicit value `false` disables it.

A mappack can also have its own `nitpicks.json`, next to its `settings.txt`. Its nitpicks replace the global ones while that mappack is played or edited, and every nitpick it doesn't list keeps its global value (see **Local Nitpick Loading** under v1.4.0).

- `dropshadow`: Forces drop shadows in loaded mappacks, outside the editor. Alias for `forcedropshadow`.
- `forcedropshadow`: Forces drop shadows in loaded mappacks, outside the editor. Alias for `dropshadow`.
- `assistmode`: Set the editor's initial Assist Mode value when Assist Mode has not already been initialised.
- `playmusicineditor`: Allows music to play in the editor.
- `disabletooltips`: Suppresses editor tooltips.
- `disablemouseinmainmenu`: Stops mouse movement from changing the main-menu selection; keyboard and joystick navigation remain available.
- `noportalgun`: Selects the classic player type.
- `mariomakergravity`: Uses the Super Mario Bros. maximum vertical speed.
- `dontpauseonunfocus`: Prevents the game from pausing when another window takes focus from it.
- `firebuttoncannonhelmet`: Fires the cannon helmet with the fire button instead of its automatic firing behaviour.
- `pipesineditor`: Loads pipe entities while editing a course.
- `noonlinemultiplayernames`: Hides online multiplayer names.
- `letterbox`: Set `letterboxfullscreen` to the supplied value, either `true` or `false`, when this key exists.
- `customportalcolors`: Uses the configured portal colours in single-player.
- `usebuttoncappy`: Triggers Cappy with the use button rather than the run button.
- `showplayercoords`: Displays each visible player's coordinates during gameplay.
- `alwaysnocustomenemybg`: Removes the background fill behind custom enemies.
- `showtime`: Displays the device's current local time.
- `showbattery`: Displays battery status and charge, when available.
- `showfps`: Displays the FPS counter.
- `showmemory`: Displays Lua memory use in B, KB, MB, GB, TB and larger units, with up to four significant digits. Press **Left Ctrl+F11** to toggle the overlay.
- `showdrawcalls`: Displays the current number of graphics draw calls. Press **Left Shift+F11** to toggle the overlay.
- `infinitelivesmultiplayer`: Gives infinite lives in local multiplayer when there is more than one player.
- `slowbackgrounds`: Draws custom backgrounds as repeated tiles instead of using the static-background optimisation.
- `nomusic`: Disables music.
- `alwaysinfinitetime`: Starts with infinite time enabled. In Boo Baffler Bash, the timer never goes down.
- `alwaysinfinitelives`: Starts with infinite lives enabled. In Jumping Juggle Jamboree, touching the ground doesn't end the game, and in Block Beat Bonanza, reviving is always available and free.
- `centercamera`: Selects the centered camera mode when loading a mappack outside the editor.
- `render3d`: Enables 3D rendering.
- `viewhitboxes`: Draws object hitboxes.
- `viewanimationnumbers`: Displays animation numbers.
- `pcversion`: Disables Android mode and enables Android-safe settings.
- `hideandroidbuttons`: Hides the Android on-screen buttons.
- `androidversion`: When truthy, set the Android mode value to the supplied value, enable Android testing mode, and update the display scale.
- `console`: Opens the LÖVE console.
- `noexitconfirmation`: Skips the editor's exit confirmation.
- `persistenteditortools`: Enabled by default when the nitpicks file exists; set to `false` to stop carrying editor tool settings between editor actions.
- `persistenteditortoolslocal`: Saves editor tool settings to the current mappack's `editorsave.json`.
- `dpifix`: Set to `true` to double window dimensions when calculating the window size, or set a number to use it as the scale factor. Applies to resizable windows.
- `noeditorpreviews`: Hides mappack preview images in the editor.
- `displayhiddenenemiesinspawner`: Shows hidden enemy types in the editor's enemy spawner.
- `completelycenteredcamera`: Keeps the camera rigidly centered on the furthest player.
- `modernmultiplayercamera`: Centres the camera on the players' average position, focuses on the furthest player if they all go off-screen, and interpolates camera movement.
- `splitscreenmultiplayer`: Enables splitscreen in local multiplayer.
- `horizontalsplitscreenviewports`: Uses a top-and-bottom layout for two-player splitscreen.
- `hurrymode`: Plays the low-time music cue when the timer reaches its threshold.
- `hurrymodeskipfanfare`: Skips the low-time sound cue and uses fast music at 99 instead of waiting until the timer drops below 99. Requires `hurrymode`.
- `disabletransitions`: Skips fade and vignette transitions.
- `infinitefireballs`: Removes the limit on how many fireballs, hammers, superballs, iceballs, boomerangs, and custom powerup projectiles the player can have active.
- `smwwaterphysics`: Uses Super Mario World-style swimming. Holding Down while swimming halves the strength of each swim stroke, and holding Up increases it by 50%. Frog Mario is unaffected.
- `nologdumping`: You can guess what this does.
- `skipintro`: Skips the intro completely and loads the main menu straight away.
- `fadeavoidantshaders`: Draws warp fades and vignettes after the active shaders, so the shaders don't affect transitions.
- `consistentvinespeed`: Moving down vines are now in the same speed as moving up vines.
- `orderedmovementtypes`: Boo Baffler Bash goes through its movement types in order, starting with Shy and looping, without Super Random.
- `invinciblesnake`: The snake in Snake Slither Scramble can't crash, without looking invincible.
- `multiplejumping`: In Jumping Juggle Jamboree, every jump press gives a full-height jump, even in mid-air, and landing on the ground adds a point and jumps you back up.
- `probabilitypasser`: In Snake Slither Scramble, the ? block and the Starman appear straight away whenever there isn't one on the screen.
- `immortalcombometer`: The bonus meter in Boo Baffler Bash always stays full.
- `removecooldowns`: The ? blocks in Rival Rumble Royale have no cooldown, so every hit gives an item.
- `classicspeedupfastmusic`: In Rival Rumble Royale, a song without a fast version is just played faster, which also makes it higher.
- `modernsizechangeanimation`: Powering up and down uses a Super Mario Maker 2 style animation instead of the classic one.
- `noairspeedcap`: Holding run in the air speeds you up to full running speed, even if you jumped from below walking speed.
- `inertiaphysics`: Jumping or falling off a moving platform keeps its speed, so you fly off in the direction it was going.
- `mariomakerblockphysics`: Blocks grow as they bounce up and shrink back as they come down, like in Super Mario Maker. Items come out of blocks in 0.4 seconds instead of 0.7.
- `mariomakerplayerphysics`: Without a portal gun, pressing left or right in the air doesn't turn you straight away, like in Super Mario Maker. The last direction you pressed is kept, and you turn that way once you stomp an enemy, bounce off a bumper, a vertical spring or a bouncy custom enemy, tail attack, fire or land.
- `dontfreezeonsizechange`: Powering up and down only freezes the player it happens to, like in SMBX2. Everything else keeps moving, and that player can't be touched until the animation is done. In Rival Rumble Royale, picking up a power-up doesn't stop you at all. The world also keeps moving when every player is dead.
- `easypausebufferinputs`: Presses and releases of player controls made while paused happen when you unpause.
- `camerasmoothing`: The camera eases after where it's going instead of moving rigidly, so it trails slightly behind.
- `backwardsmoothing`: The camera leads ahead by as much as `camerasmoothing` would make it trail. Requires `camerasmoothing`.
- `automaticenemyreload`: The Course Maker loads every custom enemy again whenever a map is loaded or tested, like before v1.4.0, so you don't have to press **refresh data**.
- `automaticbackgroundreload`: The Course Maker decodes custom backgrounds and foregrounds again whenever a map is loaded or tested, like before v1.4.0, so you don't have to press **refresh data** in the backgrounds tab.
- `automaticanimationreload`: The Course Maker reads every animation again whenever a map is loaded or tested, like before v1.4.0, so you don't have to press the **Animations** tab's arrow button.
- `automaticmapreload`: The Course Maker reads every map and preview again whenever a map is loaded or tested, or the editor panel is opened, so you don't have to press **refresh data** in the **Maps** tab.
- `unlockallworldspersistently`: Unlocks every world in every mappack when the game starts, for good, the same as typing the Konami code in a mappack whose worlds are all unlocked already. Only read from the global `nitpicks.json`.
---

# Changelog

All notable releases and updates to **Legendary Edition** are documented here.

## v1.9.5

### 🐛 Bug Fixes

- Fixed a crash when holding Backspace or another repeating key in a GUI input. The GUI now uses its own key-repeat interval instead of trying to access the menu's local slider repeat interval.

## v1.9.4

### 🧩 New Features

#### ⏸️ Easy Pause Buffer Inputs

A new nitpick, `easypausebufferinputs`, also found under **accessibility** with the other controls settings. It's off unless you turn it on.

* Presses and releases of player controls made while paused are saved in order. Players don't move or react until you unpause, then everything happens.
* The pause menu still reads the same keys. So if jump also confirms **resume**, you'll jump as the game comes back.
* Portal clicks count too, except clicks on the pause menu's buttons and sliders.
* Nothing is saved while a quit or save prompt or the controls popup is open, or in online play.

#### ⏮️ Start Over from the Very Beginning

Once you've reached a checkpoint, you can still go back to the start of the course.

* In the pause menu, hold **Ctrl** and **Shift** (either side). **start over from checkpoint** turns into **start over**, and it turns back when you let go.
* Press it, by click or keyboard, while both keys are held. The checkpoint is forgotten, collected checkpoint flags included, and the course starts from its beginning.
* It's still a death like any other: you lose a life and your form, and **skip course** counts it.
* The change is animated: the button eases to its new width, the letters both labels share glide into place, the others leave and arrive one after another, and a streak of light crosses the button. With **reduce motion**, the labels crossfade instead.
* Before you reach a checkpoint the button already says **start over**, so holding the keys does nothing.

For anyone working with the code:

* `accessibility_startover()` reads the keys at the moment of the press. `accessibility_takestartfrombeginning()` hands the choice to `levelscreen_load`, which clears `checkpointx` and `checkpointsublevel`.
* `coursestartsublevel` remembers the area the course began in, since a death at a checkpoint in another area replaces `respawnsublevel`.
* The animation is `updatestartovermorph` and `drawstartovermorph` in `accessibility.lua`, with `STARTOVERMORPH_TIME` for its length.

### ✨ Improvements

#### 🏃 SMBX2-Styled Size Changes Go Further

With **SMBX2-styled size change animation** on:

* picking up a power-up in Rival Rumble Royale no longer stops you
* enemies, blocks and everything else keep moving after every player is dead, while the camera stays put and the timer stops

#### 🔀 On-Off Switch Colours Stay As You Left Them

We've removed the on-off switch reset added in v1.9.3, as it caused too much confusion in the game, even though it makes no particular difference.

A colour you've switched on for good, such as with a big toggle button, now stays on when you:

* die and the level loads again
* travel to another level, world or sublevel
* move on to the next level

Every colour starts off when you start a new game, from any world. Continuing a saved game restores the colours you saved.

### 🐛 Bug Fixes

* The **press a key** box for controls now wraps long text and grows to fit it, in both the options menu and the pause menu.
* **Shaders Don't Affect Transitions** (accessibility) now has a description, like every other accessibility setting. It was missing in every language.

## v1.9.3

### 🧩 New Features

#### 🎮 One Input at a Time in Mappack Selection

Mappack selection now takes navigation from whichever of the keyboard, mouse or joystick you used last. Using a different one hands control straight to it, and that first press, click or movement still counts.

For example, pressing a key while a list is still sliding from the mouse wheel stops the slide, so the frame under the cursor can't take your selection back. A key you're still holding stops repeating once you move the mouse or use a joystick.

#### 🫧 Glass Warnings and Dialog Boxes

The Course Maker's unsaved changes warning, the JSON error window and the animation dialog box are liquid glass now, in place of black rectangles with white outlines.

* **Unsaved changes warning:** a glass window over a blurred, lightly dimmed editor. The dimming is weaker than before, so the glass has something to show.
* **Error window:** a glass window over a blurred background, with a thin divider under the title. It still fades in when it opens.
* **Dialog box:** a glass window with a small glass name tag for the speaker. The speaker's name tag is now centred on the screen under the box, instead of sitting on top of it at the left end, and the box moves up by the tag's height to make room. The tag and the box are one piece of glass, with rounded inside corners where they meet. Without a speaker, the box stays at the bottom. With status overlays on screen (FPS, memory, draw calls, battery or time), the box and tag move up to sit above the highest one, following it as it slides in and out. The box's size, the text and the timing haven't changed. This finishes the change described under **Glass Dialog Box** in v1.8.0, as the box was still drawing in black.
* **Reduce transparency** and **Increase contrast** (accessibility) apply to all three, like other glass panels.

#### 🔀 On-Off Switch Colours Reset on Level Load

Every on-off switch colour now turns off when:

* the level loads after you die, even if it's the same map
* you travel to another level or world, including through a world warp or an animation's **load level**
* you move on to the next level
* you travel to a different sublevel

Before, a colour you'd switched on for good, such as with a big toggle button, stayed on. Continuing a saved game still restores the colours you saved.

### ✨ Improvements

#### ⏱️ More Precise Frame Time

The FPS counter now shows the frame time to the nearest 3 decimal places, in place of a whole number. Trailing zeros are left off.

* At 225 FPS it shows `4.444 ms` (before, `4 ms`).
* At 200 FPS it shows `5 ms`, and at 0 FPS it still shows `INF ms`.

#### 🚩 One Checkpoint Flag at a Time

* Collecting a checkpoint flag now turns off every other flag you've collected, on this map and all others. You can collect an old one again to move your checkpoint back to it. If someone's still standing in it, they need to step out first.
* Your current flag shows as collected when you come back to its map, for example after a trip through a pipe to another sublevel. It remembers the colour of the player who got it.
* If you load in already touching a flag, you now collect it straight away.

* Changing size while floating, flying, cape flying, in statue form or tail attacking no longer stretches the sprite. A form that doesn't have the pose shows its jump or fall pose in the air, and its idle pose otherwise.
* If raccoon Mario takes a hit while flying or floating, or cape Mario while flying with their hands on the cape corners, and turns into big Mario, they're now in the jump pose, or the fall pose if the character has one and they're moving down.
* If raccoon Mario takes a hit and turns into big Mario while tail attacking, the swing stops and big Mario shows the pose for what you were doing underneath it, such as jumping, running or standing.
* Entering a pipe or door, or climbing a vine to another area, no longer cuts off or freezes a fire or tail attack. The attack plays out first, then the pipe, door or vine animation starts.

### 🐛 Bug Fixes

* Stopping a song while its intro is still playing now stops the intro too, and the looping part no longer starts afterwards. This covers **P-Switch** and **Mega Mushroom** music too, including when an animation or a custom enemy stops their sound.
* Music set by an animation no longer carries over to the next map. It still replaces the map's music until you leave, but the next map now starts its own, even if both maps use the same song.
* The **playmusic** animation action no longer cuts off sound effects. It only stops the music.
* Using **skip course**, **start over** or **respawn at previous death** while a song's intro is playing no longer starts the looping part as the pause menu closes.
* Custom enemies no longer sometimes report a missing **animationstart** frame when the JSON has one. This happened with keys written in mixed case, such as `animationStart`, and could drop other settings too.
* A custom enemy built on a `base` now overrides the base's settings however its keys are capitalised.
* Mouse input is now off while the screen fades to black, like keyboard and controller input already was. The game and your controls stay live while the screen fades back in, and during the circle vignette.

## v1.9.2

### 🧩 New Features

#### 🎵 Top Priority Music Changers

Music changers have a new **top priority** checkbox in their right-click menu (attribute `toppriority`, off by default). While a top priority music changer is on, its song plays before anything else in the music priority. It starts the moment the changer is switched on, whatever music is playing, including the star theme while a player has a Starman.

The order, from the top:

1. Top priority music changers
2. Mega Mushroom
3. Starman
4. DK Hammer
5. Swimwing
6. P-Switch
7. Other music changers
8. The course's music

* **Several on at once:** the one switched on last plays. Where the changers sit in the course doesn't matter.
* **Staying on:** switching on a music changer never switches off a top priority one. A normal music changer still replaces other normal ones.
* **Waiting underneath:** a normal music changer switched on during a top priority song stays on, and plays once every top priority one is off and no powerup or P-Switch theme is going.
* **Switching off:** the music goes back to the most recently switched on top priority music changer that's still on, then to whatever is next in the order above.
* **Low time:** switching one on during the warning sound cuts the warning off and starts the song straight away. If it's already on when the warning starts, the warning plays first and the song follows. Either way, it uses its fast version if it has one.
* **Older courses:** their music changers have **top priority** off, so they work like before.

#### 👾 Top Priority for Custom Enemies

Custom enemies that use a music changer's functions can be top priority too. Give the enemy `"toppriority": true` and it follows the same order as a top priority music changer. It doesn't matter what the enemy calls the functions, so the mappack doesn't need the music player primer's names.

* **Song:** the enemy's `music` value. With no song, or `none`, it's silent.
* **Staying on top:** an enemy can set a high `playorder` (the music stopper in Super Mario Bros. Encore uses `99e99`) to stay above every other top priority song while it's on.
* **Stopping:** its song stops with the rest of the music, for example when the player dies.
* **Crash fix:** an enemy using the music changer's stop function, such as Encore's music resetter, no longer crashes the game.

For anyone working with the code: `musicchanger:gettopprioritylist()` returns everything that's on with `toppriority`, whether it's a music changer or not. `musicchanger:gettoppriority()` returns the one that wins, or `nil`, and `playtopprioritychanger()` in `game.lua` plays its song. For music changers, the attribute is the fourth value of the right-click data.

#### 🙃 Head Hits, Stomps and Kills Follow Your Gravity

With gravity pointing left, right or up (from purple gel), blocks and enemies now work from your point of view instead of the screen's.

| Gravity | Hit blocks on their | Stomp enemies on their | Stomp bounces you |
|---|---|---|---|
| Down | bottom | top | up |
| Left | left side | right side | right |
| Right | right side | left side | left |
| Up | top | bottom | down |

* **Blocks:** bumping the old "ceiling" side no longer counts as a head hit unless your gravity is down. This covers tiles, flip blocks, POW blocks and block switches that are pressed from below.
* **Stomping:** works for built-in and custom enemies, and only from the side listed above. Resting shells still get kicked.
* **Up gravity and plain ground:** landing on ground that isn't a block still gives you normal gravity back.

Custom enemy kill attributes turn with you too. This table shows which sides of the enemy each one covers (`kills` still covers all of them):

| Attribute | Down | Left | Right | Up |
|---|---|---|---|---|
| `killsontop` | top | right | left | bottom |
| `killsonbottom` | bottom | left | right | top |
| `killsonleft` | left | top | bottom | left |
| `killsonright` | right | bottom | top | right |
| `killsonsides` | left, right | top, bottom | top, bottom | left, right |

### ✨ Improvements

* Quadgroup index crashes occur when attempted to index where quadgroup isn't a table.

### 🐛 Bug Fixes

#### 💾 Saving Built-in Mappacks

Saving a level in a mappack that comes with the game, such as `smb`, `portal` or `alesans_entities_mappack`, now works. The game saw the mappack's folder inside itself and never made one in the save directory, so there was nowhere to write the file. Your changes go to the save directory and load in place of the built-in files.

#### 🟪 Holding Jump onto Purple Gel

Jumping onto purple gel on a ceiling while still holding jump now sticks you to it properly. Before, the game thought you were still falling until you let go of the button.

#### 👟 Stomp Bounces with Up Gravity

Bouncing off some enemies with up gravity used the wrong bounce speed, which could break your movement. They now bounce you away normally.

#### 🧗 Falling Off a Fence

Climbing down off the bottom of a fence now switches to the regular falling animation. Before, the player let go of the fence but kept the fence climbing pose while falling.

#### 🧱 Silent Head Hits in Split Screen

**Minigame note:** in Rival Rumble Royale, a human player hitting a regular tile (such as the overworld ground tiles) with their head now plays `blockhitsound`. Before, it was often silent with three or four viewports. Those viewports show more of the level than their size, but the on-screen check only counted their size. Roulette blocks weren't affected.

The same check is used in all split screen, so other things that only happen on screen now cover the whole of each viewport too.

#### 🎥 Camera on Teleports

When an animation or an enemy teleports a player, the camera now cuts straight to where it's going, with **smooth camera** on or off. The previous and current camera are both set to the new position, so nothing eases over from the old spot, including with the centered and modern multiplayer cameras. In split screen, only the viewports following a teleported player move. Disabled scrolling and autoscrolling are left as they are. As before, an enemy's teleport only counts when it moves the player more than 4 tiles across or down.

#### 🚪 Warps and Fades

* The whole game now freezes while the screen fades to black.
* **Multiplayer:** the pipe countdown starts as soon as any player starts warping or enters a door. If it runs out while someone is still going in, the fade waits for them.
* **Multiplayer:** vines that lead to another subzone now use the same delay.
* **Multiplayer:** while a level warp is waiting, players can only join it. Other pipes, doors and vines are off. Levels loaded by animations still load.
* Fixed the walk animation freezing when entering a horizontal pipe from a platform.

#### 🌟 Kirby Character HUD

Fixed the HUD of the [Kirby character](https://forum.stabyourself.net/viewtopic.php?t=5533) drawing out of place, with the health bar over the ability name. Camera-relative enemies now keep any position their custom timer or movement gives them, and still follow the camera without lag.

The same fix also brings back the health bars on enemies Kirby attacks, which didn't show in Legendary Edition before. They're part of the character and share the HUD's camera-relative settings, then move to their enemy.

## v1.9.1

### ✨ Improvements

#### 🧱 Pause Menu Button Stack

With **Respawn where you died** off, **start over** was never given a position, so it was drawn in the top left corner of the window. The code that places the stacked buttons looped over a list whose first entry (the respawn button) is missing when that setting is off, and the loop stopped at the gap. Each button is placed on its own now.

* **Respawn where you died off:** a stack, top to bottom: **start over**, **accessibility**, **skip course**. **Skip course** is left out until it's on offer, and **accessibility** drops to the bottom then. The pause menu's two columns move up to make room, like they do for any other stacked button.
* **Respawn where you died on:** unchanged: **start over**, **respawn at previous death**, then a row with **accessibility** and **skip course** side by side.
* **Keyboard and joystick:** Up and Down step through the stack one button at a time. Left and Right only do something in the side by side row. Down from the last button still goes to the accessibility page.

#### 🎥 Cameras Update While Paused

Changing **splitscreen multiplayer** or **horizontal splitscreen viewports** from the pause menu's accessibility page now fixes the camera at once, even though the game doesn't update while paused. Before, the old layout stayed on screen until the pause menu closed.

* **No splitscreen:** when splitscreen is switched off, the shared camera goes back to the players and the tiles are built for it again.
* **Splitscreen (vertical only):** with **horizontal splitscreen viewports** off, the viewports sit side by side, each with its camera on its player.
* **Splitscreen (horizontal only):** with **horizontal splitscreen viewports** on, the viewports sit one above the other, each with its camera on its player.
* **Switch order doesn't matter:** all three layouts are updated whichever one was on before, and **horizontal splitscreen viewports** can be changed while splitscreen is off, so the next time it's switched on it already has the right layout.

#### ⏭️ Skip Course Freezes the Game

When **skip course** is pressed in the pause menu, the game stays frozen while the screen fades out, as if it were still paused. Before, the pause menu closed and the game ran again under the fade. The freeze ends when the fade is over and the next course is loading (or straight away when transitions are off).

#### 🚫 Inputs Off During the Warp Fade

While the warp fade to black is on its way up, no keyboard or joystick input reaches the game. The pause key and the pause button are included.

* **Presses:** key and button presses are ignored, so the game can't be paused, and nothing can be started, during the fade.
* **Held controls:** held keys, joystick buttons, sticks and hats count as let go until the fade is over (`checkkey` and `joystickaxisdown` return false).
* **Releases:** releases still go through, so nothing stays stuck.
* **Mouse:** not affected.

#### 🖱️ Mouse or Aim Axis, Whichever Was Used Last

A player who uses the mouse (on any keybind page, **Uses the mouse**) and also has aim axes bound (`aimx` / `aimy`) now aims with whichever of the two was used last, only while the game is updating (not paused, not frozen, not in the Course Maker).

* **Moving the mouse:** sets the portal gun to the mouse. It aims at the cursor, and the left and right mouse buttons shoot the portals.
* **Pushing a bound aim axis:** sets the portal gun to the control-dependent inputs. It aims with the axes, and the **portal1** and **portal2** binds shoot, joystick buttons included. The mouse buttons shoot nothing for that player until the mouse is moved again.
* **A held stick:** only counts when it has moved since last time, so a stick held still doesn't keep taking the aim back from the mouse.
* **Every keybind page:** the mouse buttons used to shoot for the page 1 mouse owner only, while aiming already followed the mouse owner of any page. They now shoot for every player whose portal gun is on the mouse.
* **Starting point:** the mouse, as before. Ticking or unticking **Uses the mouse** starts it again from the mouse.
* **Without aim axes:** a player who uses the mouse but has no aim axes bound always uses the mouse.

#### 🎛️ Controls Menu Row on Page Change

In the controls menu (the options menu's **controls** tab and the pause menu's controls popup), a page where **Uses the mouse** is on has no **aimx** row or the ones under it. When the page is changed to one of those pages with the keyboard or joystick on **aimx** or a row under it, the selection moves up to the **pause** row, the last row that's left. Before, it stayed on a row that wasn't there.

#### 🧭 New Game Warning Alignment

The main menu's "starting a new game will delete your existing save!" popup now centres its **new game** and **go back** options as a pair, with the same gap as the reset warning's two options. Before, **go back** was placed with the two lengths subtracted instead of added, so it only lined up when both words were nearly as long as each other. With **Better English**, where it reads **back**, it ran straight on from **new game** (NEW GAMEBACK). The mouse's hit areas use the same layout (`newgamewarning_layout()` in `menu.lua`).

For anyone working with the code: `gameinputblocked()` in `game.lua` is the one check for this. It's true while `warpfade` is set in the game. `accessibility_skipfrozen()` and `accessibility_refreshcameras()` are in `accessibility.lua`.

## v1.9.0

### 🧩 New Features

#### 📦 Mappack Asset Preloading

When **Skip intro** is off, the selected mappack's assets and character skin previews load behind the intro. The menu skips its loading overlay when the mappack assets are ready. These background tasks yield in small slices, preventing the brief freeze when the menu opens and removing the severe lag during asset loading.

#### 🫧 Liquid Glass Utils Buttons

The **Utils** menu now uses the same liquid glass buttons as the main menu.

#### 📊 Status Overlays During Loading

The FPS, memory, draw calls, battery and time overlays render above everything except the overlay fade (the loading overlay's dimming and its loading text), so they stay visible over warp fades, vignettes and the rest of the screen (see **Warp Fades and Loading** below). The memory and draw-call overlays animate into position, stacked below FPS when the other overlays are visible. Memory scales from B through KB, MB, GB, TB and larger units, showing up to four significant digits with trailing decimal zeroes removed. Press **LCtrl+F11** to toggle memory and **LShift+F11** to toggle draw calls. Press **F11** with no modifier keys held to toggle FPS. The FPS readout includes its frame interval in milliseconds, rounded to the nearest whole millisecond, for example `FPS: 50 (20 ms)`; it shows `INF` when FPS is zero. FPS, memory and draw calls now sit at the bottom-left, while battery and time sit at the bottom-right. Main-menu author credits are centred on the game width.

#### 🌑 Warp Fades and Loading

The FPS, memory, draw calls, battery and time overlays are drawn after warp fades and vignettes, so the fade no longer covers them. Before, they were drawn before the fade, so they went black with everything else. Only the overlay fade (the loading overlay's dimming and text) is drawn above them.

* **Above the fade:** this goes for the fade to black, the fade back in and the vignette, whether the fade is a pipe, a door, a warp or the one before a loading overlay. With **Shaders Don't Affect Transitions** on, the warp fade is drawn after the shaders, so the overlays are drawn after it too, and the shaders don't affect them while a fade is on screen.
* **Under the overlay fade:** while background work runs (see **Background Loading** under v1.4.0), the overlays are drawn over the frozen picture, then the loading overlay's dimming and text are drawn over them. They look dimmed like the rest of the screen, and the loading text is always readable.
* **Frozen while loading:** while background work runs, the overlays stop updating. Their text, colours and slide positions stay as they were on the last frame drawn before the work started, so the FPS number doesn't jitter under the loading text and the memory and draw call readings don't jump. They update again as soon as the work is done.
* **After a warp fade:** when the loading overlay follows a fade to black, the overlays are drawn over that black, under the loading overlay's dimming and text, like with any other loading overlay.

For anyone working with the overlay code:

* `warptransition_active()` in `game.lua` says whether a warp fade, fade in or vignette is on screen. `lovedraw` in `main.lua` only needs it with `fadeavoidantshaders`: the warp fade is drawn after the shaders then, so the status overlays wait until after it, unless the loading overlay is being drawn, which has to stay above them. Without `fadeavoidantshaders`, `lovedraw` draws the status overlays after everything else, right before the loading overlay and the shaders.
* `statusvalue(key, compute)` in `main.lua` gives a status overlay's text and colours: it runs `compute` every frame, but returns the last result while `overlaytask` is running. A new overlay that works out its text every frame should go through it to freeze the same way.
* `overlaytask_snapshot` takes the frozen picture without the status overlays or the dimming. `overlaytask_draw(drawunder)` draws it, runs `drawunder` (`lovedraw` passes `drawstatusoverlays`), then draws the dimming and the loading text over it.
* `overlayfrozen.warpfaded` is gone.

#### 🧩 Shaders and Warp Transitions

The **Shaders Don't Affect Transitions** accessibility setting changes the warp fade and vignette render order. When enabled, the warp transition draws after the active shaders. When disabled, shaders draw after the warp transition. The same behaviour is available as the `fadeavoidantshaders` nitpick.

#### 🎨 New Shaders

* Amber Terminal: Amber phosphor monitor: dark brown to bright amber, a soft glow, scanlines, light noise and a very slight flicker.
* Dream Warp: A slow wobble that breathes in and out, a faint ghost of the picture a moment ago, soft bloom and a lilac pastel wash.
* Golden Hour: Low warm sunlight: amber highlights, rosy shadows, a soft glow around the bright parts and a haze of light from the top right.
* LCD Grid: Handheld screen look: every game pixel is its own cell with dark gaps and faint red, green and blue stripes, slightly washed out. Best at a window scale of 2 or more.
* Pencil Sketch: Ink-grey outlines and crosshatching that gets denser in the dark parts, over a faint colour wash on grainy paper. The lines redraw 8 times a second, so it looks hand drawn.
* Solarize: Tones brighter than a threshold flip to their negative, per colour channel. The three thresholds drift slowly out of step, so the colours keep shifting.

#### 🧢 Hat Assets

* Removed the poncho hat, moved the aviator hat to ID 34 and added a new cowboy hat as ID 35. Existing saved aviator selections are migrated; saved poncho selections are cleared.

### ✨ Improvements

* The **stop testing level** button is inactive while the pause menu is open, so it can't be hovered or clicked behind the menu.

#### 🎮 Gameplay and Animation

* Players wearing a shoe, stiletto, Lakitu cloud or Dry Bones shell no longer automatically climb vines.
* Animation actions that change player attributes now skip dead players and are discarded, not queued for when they respawn.
* The animation editor's dropdown now animates closed after you choose an option.

#### 🎨 Skins and Sliders

* The skins dropdown keeps the outgoing character's preview intact until its selection animation finishes. Changing character still resets colourables and hats to that character's defaults; changing again mid-animation starts the preview from the newly selected character.
* Arrow-key sliders change by one step on a press. Holding a direction waits 0.5 seconds, then repeats every 1/30 second; holding both directions makes no change. This applies to colourables and other arrow-adjustable sliders. GUI text and numeric inputs use the same timing for held characters, backspace and cursor movement.
* Skin sliders no longer start dragging when you click the track away from the handle.
* Saved hats are cleared on startup when the selected character can't wear hats.

#### 🛠️ Utils Menu

* Opening a utility resets its unsaved form state, while saved projects and generated files remain untouched.
* Opening the Utils menu selects its first button.

#### 🪟 Editor and Loading

* Liquid glass panels stay transparent while the editor menu zooms in and out, instead of appearing as black areas.
* Liquid glass in the editor menu now bends and splits its colours at its edges by the same amount while the menu zooms in and out as it does once it's open. Before, the edge bend and the red and blue split (see **Liquid Glass Edges** under v1.8.0) were 1/`scale` as strong during the animation, since they were counted in game pixels but read from a canvas drawn at the window's scale. `guiglass.readfrom(src, kx, ky, ox, oy, unit)` takes `unit`, how many of `src`'s pixels a game pixel is (1 by default), and the editor passes `scale`.
* The editor menu, minimap and map resize popups are put on the screen premultiplied while they zoom and fade, like the other editor popups. Before, the translucent parts of liquid glass (its edges, shine and shadow) were faded twice and looked dark or patchy until the animation finished.

### ❌ Removals

The `debugGraphs` nitpick and its graph library have been removed, along with the FPS, memory, frame-time and draw-call graphs. FPS, memory and draw calls are now available as independent overlays.

## v1.8.0

### 🧩 New Features

#### 📁 Saving Mappack Content

The mappack directory is now created before saving any content to it, not only when saving a map.

#### 🛤️ Smoother Track Grabbing

Tracked objects now snap onto a track when the centre of their hitbox reaches the track hitbox, rather than as soon as any part of the object collides with it. This makes the hand-off smoother.

* When an object reaches the end of a track, it keeps the exact `speedx` and `speedy` it had while moving along it.

#### 🎚️ Animated Keyboard Sliders

Sliders now glide to their new values when changed with the keyboard, including accessibility settings in the options and pause menus. Mouse dragging and typed values still apply straight away.

#### 🎬 Intro Motion Graphics

The intro texts now sit on top of 3D motion graphics, like an After Effects title background. A randomiser rolls one when the game boots, and it keeps moving for as long as the intro is up. It never changes into another one.

* There are **100 scenes** to roll from: the six first ones (tumbling shapes, a twisting tunnel, linked points, a wire landscape, rippling blocks and glowing ribbons), 28 clouds of dots, 24 wire surfaces, 18 sets of glowing lines, 14 groups of tumbling solids and 10 polygon patterns. Colours, camera and layout are random each time. Nothing remembers the last launch, so the same kind of scene can come up twice in a row.
* The middle is darkened and the intro texts are always outlined, so they stay readable.
* **Reduce motion** (accessibility) slows it right down.
* **Skip intro** skips it along with the rest of the intro.
* The intro texts no longer use the author colour (`authorcolour` is gone). Instead, the white of the letters (not the outline) gets a vibrant colour overlay in the hue of the graphics behind them, and changes with them.
* The letters are liquid glass blobs: rounded and gently wobbling, with a lit rim that bends the graphics behind, under the same colour overlay. **Reduce motion** stops the wobble.
* The intro now lasts as long as its sound, rounded up to a multiple of `introfactor` (5 seconds, set at the top of `intro.lua`): a sound of 5 seconds or less gives 5, anything longer up to 10 gives 10, and so on.
* The intro text about GTA 6 coming out is gone, now that the game has had its release date.

It all lives in the new `intromotion.lua`.

#### 🧭 Icon Tabs

The options menu no longer picks its tabs from a dropdown. A row of five icon buttons sits along the top instead, so every tab is one click away.

| Icon | Tab |
| --- | --- |
| Gamepad | **controls** |
| T-shirt | **skins** |
| Sliders | **misc.** |
| Lightning bolt | **cheats** |
| Person with arms out | **accessibility** |

* All five buttons are the same size (38x11 game pixels) with the same 4 pixel gap between them, and the row is centred in the options box.
* The open tab's button is green with a white icon. The others have grey icons that turn white when hovered.
* Hovering a button shows the tab's name under it. The `disabletooltips` nitpick hides it.
* With the keyboard on the tab row, the open tab's button looks hovered. Left and Right (or A and D) switch tabs, as before. Enter and Space no longer do anything there, since there's no list to open.
* The icons are drawn with strokes, like the checkbox's tick mark, so they stay sharp at any scale.
* The **cheat** tab is now called **cheats**.
* The buttons ignore the mouse while you're binding a key, and while the language menu or the reset warning is open.

#### 🛠️ Icon Tabs in the Editor

The editor's text tabs are now icon buttons as well, in all four rows.

| Row | Icons, left to right |
| --- | --- |
| Main tabs | house (**main**), four tiles (**tiles**), hammer (**tools**), folded map (**maps**), pencil (**custom**), film strip (**animations**) |
| Tiles | nine dots (**all**), bricks (**smb**), two portals (**portal**), pencil (**custom**), play (**animated**), cube (**objects**), star (**entities**) |
| Custom | palette (**graphics**), four tiles (**tiles**), landscape (**backgrounds**), speaker (**sounds**), letter T (**text**), spiked ball (**enemies**) |
| Custom > text | HUD screen (**hud**), flag (**ending**), tower (**castle**), monitor (**levelscreen**), screen with a plus (**custom hud**) |

* Every button is 38 pixels wide with a 4 pixel gap, the same as in the options menu. Main tabs are 17 tall and subtabs 15, as before.
* The open tab's button is green. Hovering a button shows its name, in the current language. The `disabletooltips` nitpick hides it.
* **entities** used to sit on its own at the right of the tiles row. It's now last in the row, with the same gap as the others.
* The editor's buttons are a bit darker than other glass buttons, so the level behind them doesn't hide the icons.

For anyone working with the GUI code:

* The icons live in the new `tabicons.lua`, along with `tabicons.button`, `tabicons.drawbutton` and `tabicons.tooltip`. `tabicons.draw(name, x, y)` draws one on a 9x9 grid of game pixels in the current colour.
* In `menu.lua`, `options_tabbar_update` replaces `options_tabdropdown_update`, and the widgets are `guielements["tabbutton_1"]` to `guielements["tabbutton_5"]` instead of `guielements["optionstabdropdown"]`.

#### 💧 Liquid Jelly Tooltips

The names under the tab icons (in the options menu and the editor) and the accessibility setting descriptions (in the options and pause menus) now move like liquid glass.

* A box grows out of its anchor, then stretches one way while squashing the other until it settles. It's the same spring the glass buttons wobble on.
* An accessibility description comes out of its left side in the options menu, and out of its bottom in the pause menu. Tab names grow from their middle.
* Closing, it swells a little and then shrinks away.
* Moving to another tab or setting, the old box goes before the new one pops out.
* Wide boxes, like the descriptions, stretch outwards by less, so they stay near their place.
* **Reduce motion** (accessibility) turns all of this into a plain fade.
* Descriptions still wait a second before showing. Tab names still show straight away, for the mouse or the keyboard, whichever you used last.

For anyone working with the GUI code: `guiglass.popup(owner, key, stretch)` runs the springs and `guiglass.drawpopup(x, y, w, h, lines, sx, sy, alpha, anchor)` draws the box. The settings are `POPUP_OPEN_K`, `POPUP_OPEN_D`, `POPUP_CLOSE_K`, `POPUP_CLOSE_D` and `POPUP_KICK` in `guiglass.lua`.

### ✨ Improvements

* `updateangle` now runs during modern size-change animations, so the player's aim keeps updating.
* Fixed an extra mid-air jump when jumping out of rising water while wearing a Dry Bones shell.
* Dead players are now drawn above the world layers, in front of foreground tiles and objects.

#### 💬 Glass Dialog Box

The dialog box that an animation's `dialogbox` action shows at the bottom of the screen is liquid glass now, the same as the menus' windows. Before, it was a see-through black box with a white outline.

* The box is a glass window (`guiglass.window`): rounded corners, a lit rim that bends what's behind it, and a soft shadow. The white outline is gone, since the rim takes its place.
* The speaker's name tag above it is a small glass pane with the same rim strength, with rounder corners to suit its height. It still sits right on top of the box, and the name is still drawn in the speaker's colour.
* The box keeps its size and place (45 game pixels tall, 4 pixels in from the screen's edges), and the text is where it was, so no animation needs changing.
* **Reduce transparency** (accessibility) turns it into plain panes like every other glass panel. **Increase contrast** darkens it too.
* Nothing about how the text types out has changed: the speed, the sound, the colours and the time before it goes away are all the same.

For anyone working with the dialog code: `dialogbox:draw` in `dialogbox.lua` draws the box with `guiglass.window(x, y, w, h)` and the speaker tag with `guiglass.box(x, y, w, h, r, alpha, {rimstrength = 0.55})`. It doesn't draw a rectangle or an outline itself any more.

#### 🪟 Glass Mappack Menu

The **local**, **dlc**, **daily challenge** and **minigames** pages now sit on a liquid glass panel, the same one the options menu uses. The lists are clipped to that panel's area.

* The see-through black backing behind the pages is gone, and so is the extra one shown while DLC downloads.
* On the daily challenge page, the challenge, **highscores** and score boxes are glass too.
* Fixed: while a page slid across, glass on it could show the other page through itself.

#### 🔍 Clear Liquid Glass

The liquid glass no longer blurs what's behind it. It's shaded like real glass instead: you see the game or menu through it sharp, bent by a curved edge and lit from the top left. Before, everything behind a panel was frosted (`guiglass.blur` was 2).

* **Clear middle:** the middle of a panel shows the backdrop as it is, with the fill colour laid over it (0.5 by default, up from 0.42, so text on a busy backdrop stays readable). The colours are a little less boosted than before (1.15 times, down from 1.35), since a sharp picture is already crisp.
* **Light on the glass:** a soft window reflection streaks in from the top left and a fainter bounce sits at the bottom right. Both run along the panel's diagonal and scale with its size, so every panel gets the same look. The glass is a little darker towards the bottom, as if it were thicker there.
* **Rounder edge:** the bent edge is wider, 0.4 of a small panel's shorter side and at most 8 game pixels (before, 0.35 and 6), and bends the backdrop further (`guiglass.refraction` is 2.4, up from 1.6). The band just inside the rim is a little darker, the corners most, the way a thick edge throws light away, and a glow runs along the inside of the edge.
* **Pause menu:** the blur over the whole screen behind the pause menu stays. It has its own setting now, `guiglass.backblur` (2).
* **Faster:** with no blur, a panel only copies the frame once and reads it. The two blur passes are skipped.
* **Frosted glass:** set `guiglass.blur` to 1 or more to get the blur back behind every panel. It also works with the edge bend, the colour split and the new lighting.

#### 🌈 Liquid Glass Edges

The glass bends and splits what's behind it along its sides and corners, so it looks more like a thick piece of real glass. The colour split uses the same idea as the separator shader (`shaders/seperator.frag`): the red channel is read a little one way, the blue channel a little the other way, and green stays put.

* **Sides:** the red and blue reads move across the edge, 2 game pixels each way at the very edge (`guiglass.separation`, the same 2 pixels as the separator shader). On the left and right sides that's sideways, exactly like the separator shader. On the top and bottom it's up and down. The split fades out towards the inside, over the same band the lens bends in, so the middle of a panel stays clean.
* **Corners:** the split fans out around the curve, and the corners bend the backdrop 1.6 times as far as the sides (and glow a bit more along the inside of the edge), the way a lens bends more where the glass curves in two directions. The sides run into the corners smoothly, starting half a corner radius before the curve. Circle buttons, like the Android **A** and **B**, are all corner.
* The split is now worked out for the whole edge band. Before, it only drew in the outer half of the bend, and it moved the colours by less than a pixel of the blurred backdrop, so it was close to invisible.
* It costs 2 extra reads per pixel, only along the edge band (8 game pixels wide at most). The middle of a panel costs what it did before.
* The Android touch buttons get both changes too, in the size of the game's own picture (they read the game's canvas, a fraction of the window's size).
* **Reduce transparency** (accessibility) still turns the glass into plain panes, so they have no bend, no split and no shading, the same as before.

For anyone working with the GUI code:

* `guiglass.blur` is now 0 by default (clear glass). New settings `guiglass.backblur` (2, the blur `guiglass.blurbehind` draws over a whole canvas) and `guiglass.separation` (2, the colour split at the edge, in game pixels, 0 turns it off). `guiglass.separation` and `guiglass.refraction` are scaled the same way, so with `guiglass.readfrom` they're in pixels of the canvas being read.
* The glass shader's seventh setting, `u[6]`, also holds the split in its third value (`u[6].z`, in target pixels). Its first two values are still the uv offset of the backdrop copy.
* In the shader, `corner` is 0 along a straight side and 1 in a corner's curve, and `cornerboost` (1 to 1.6) scales the bend, the split, the edge shading and the inner glow with it. `bodylight()` is the reflection and thickness shading.

## v1.7.1 (Sonic update)

### 🐛 Bug Fixes

#### 🦔 Custom Characters Using the Player's Fire Function

* Fixed a crash with characters that run the player's `fire` function on one of their own helper enemies, like the Sonic character. The game stopped with `attempt to call method 'mmturn' (a nil value)` as soon as the helper fired. The Mario Maker Player Physics turn (`mmturn`, new in v1.7.0) was called as a method on whatever object was firing, and a helper enemy standing in for a player doesn't have that method.
  * All 11 `self:mmturn()` calls in `mario.lua` and the one in the bumper code in `enemies/grinder.lua` now go through `mario.mmturn(self)`, so it works on any object. Nothing changes for real players. A helper enemy with no stored turn direction is left alone.
  * For anyone working with the player code: if you run a player function on something that isn't a player, call the Mario Maker Player Physics helpers as `mario.mmturn(obj)` instead of `obj:mmturn()`.

#### 🎥 Centered Camera and Characters That Move the Player Every Frame

* Fixed the camera stuttering sideways with `completelycenteredcamera` and camera smoothing both on, while a character like Sonic was in the air. Any enemy with `teleportplayer` that moved the player, even by a tiny amount, started the centered camera's 0.25 second transition (the one made for portals). Sonic's movement controller moves the player a little every frame, so the transition kept restarting from a standstill, and the smoothed camera made the lag show.
  * An enemy's `teleportplayer` now only starts that camera transition when it moves the player more than `cameralerp_teleportdist` tiles (4 by default), along either axis. The player is moved exactly as before. Portals and far warps still get the transition.
  * For anyone working with the enemy code: this is in the `teleportplayer` block of `enemy:update` in `enemy.lua`. The distance is set in `variables.lua`, next to `cameralerp_duration`.

## v1.7.0

### 🧩 New Features

#### 🔄 Mario Maker Player Physics

A new nitpick, `mariomakerplayerphysics`. **Generate Nitpicks File** adds it to an existing file.

Without a portal gun, pressing left or right in the air no longer has to wait for the ground to decide which way you face. The game keeps the last direction you pressed (the stored direction), and you turn that way as soon as you:

* stomp an enemy (or bounce off one),
* bounce off a bumper while coming down onto it (only when your vertical speed is above 0, so a bumper hit from below or while rising doesn't turn you),
* bounce off a spring (vertical springs only: springs, green springs and vertical small springs),
* bounce off the top of a custom enemy with `bouncy` or `bouncyontop`,
* tail attack as Raccoon or Tanooki,
* fire (fireballs, iceballs, superballs, hammers, boomerangs and custom powerup projectiles),
* or land.

For example:

* You jump while moving right, still facing left, and press right. The stored direction is now right, so you face right as you land.
* If you press left after that, before landing, the stored direction is left again, and you face left as you land.
* Each left or right press changes the stored direction. Only the last one counts.
* With nothing pressed in the air, nothing is stored, so you land facing the way you already were, the same as before.
* A player with a portal gun isn't affected: they face where the gun points, as before.

The stored direction is dropped when you're no longer in the air and in control: swimming, climbing a vine or a fence, turning into a statue, riding a clear pipe, the flagpole, a pipe, a size change animation and so on. With `right` gravity, the presses are swapped the same way walking on the ground swaps them.

For anyone working with the player code: `mario:mmstoredirection(key)` keeps a press (`leftkey` and `rightkey` run it), `mario:mmcanstoredirection()` says whether one can be kept right now, and `mario:mmturn()` turns the player to `mmstoreddirection` and clears it. `hitspring`, `hitspringgreen`, the bouncy custom enemy bounce in `floorcollide` and the bumper bounce in `grinder:passivecollide` (`enemies/grinder.lua`) run it too. `MarioMakerPlayerPhysics` is the nitpick's global.

### ✨ Improvements

#### 🫧 Liquid Glass Touch Buttons

The on-screen buttons on Android (the d-pad, **A**, **B**, **U**, **+**, **R**, the portal buttons, **START**, the Course Maker's buttons and the player buttons) are now liquid glass, the same as every other button (see **Liquid Glass** under v1.3.0). Before, they were drawn from `android/skin.png`.

* Each button blurs whatever is behind it, inside its own shape, and its edges bend it like a lens, with the lit rim, the shine and the soft shadow.
* Round buttons (**A**, **B**, **U**, **+**, **R** and the portal buttons) are circles. The rest have the GUI's rounded corners, 0.3 of their shorter side.
* The d-pad shows an arrow on each button, pointing its way. **START**, the letters and the Course Maker's icons are drawn on the glass, the same as before.
* **Pressing:** holding a button squashes it wide and leans it a little towards your finger, and it follows your finger while it moves. It holds that shape until you let go, then wobbles back with a jelly. It also grows a little (1.03 times) while it's held.
* **On:** a button that's switched on is a white pane with black text or icon and a lit rim, like the open tab in the mappack menu, and grows the same 1.03 times without leaning. That's **B** and **+** while run lock is on, the Course Maker's toggles (hide buttons, right click, tools, eyedropper, paint bucket, replace and background tiles) and the player button for the player you're controlling.
* Portal buttons are tinted with your portal colours, as before.
* Being held, switching on or off, and coming and going all ease with `ease_in_out_quad` over 0.25 seconds (`TOUCHGLASS_TIME` in `androidbutton.lua`), the same as the GUI. A button grows in from 0.85 of its size as it fades in, and shrinks back as it fades out, for example when the Course Maker's buttons are hidden.
* **Reduce transparency** (accessibility) makes them plain panes with a flat outline, the same as the rest of the GUI (see **No Liquid Glass Opacity** below). Portal buttons keep their colours, and buttons that are on are white.
* **Increase contrast** makes them darker with stronger rims, and **Reduce motion** stops the squash, jelly, lean and growing. Buttons then only fade in and out.
* The glass reads the game's own picture (400x224), not the window's, so the blur costs the same however big the screen is. It's blurred again once a frame for the buttons, so they show everything under them, menus and the HUD included.
* Where each button goes still comes from `android/skin.json`, so the layout hasn't changed.
* **Your own skin:** a `skin.json`, `skin.png` or `skin.zip` in `alesans_entities` still draws its image, the same as before. Add `"liquidglass": true` to its `skin.json` to use glass with its layout instead. To get the old look back, copy `android/skin.json` into `alesans_entities`: it draws `android/skin.png`.
* `"lowres": true` skins draw the glass on the game's picture, at its resolution, reading the same blur as the menus' glass.

For anyone working with the Android code:

* `androidLiquidGlass` says whether the buttons are glass. `androidLoad()` sets it: glass unless the skin is your own and has an image, or the skin's `skin.json` has `"liquidglass": true`.
* `touchButton:drawglass()` draws a button as glass, and `touchButton:draw()` runs it whenever it isn't given a sprite batch. `touchButton:glassmix(key, on)` eases `heldmix`, `onmix` and `showmix`. A button with `arrow` set (`"left"`, `"right"`, `"up"` or `"down"`) draws that arrow with `touchButton:drawarrow(x, y, size)`.
* `touchButton:mousepos()` gives where the finger is on the button, for guiglass's lean. `touchButton:press` and `touchButton:moved` keep it up to date (`love.touchmoved` runs `moved` on the button a finger is holding), and `press` and `release` run `guiglass.press` and `guiglass.release`.
* `androidGlassReadFrom()` points the glass at `canvas`, placed and scaled the way `love.draw` put it on the window (letterboxed or stretched). `androidDraw()` runs it before drawing the buttons and `guiglass.readfrom()` after.
* The settings are at the top of `androidbutton.lua`: `TOUCHGLASS_TIME`, `TOUCHGLASS_SHOWSCALE`, `TOUCHGLASS_HOVERSCALE`, `TOUCHGLASS_ONTINT`, `TOUCHGLASS_PORTALTINT` and `TOUCHGLASS_ARROWSIZE`.

For anyone working with the GUI code:

* `guiglass.readfrom(src, kx, ky, ox, oy)` makes every panel drawn after it read `src` as its backdrop, for glass drawn somewhere that can't be read back (the window). `src` is drawn on the target at `ox`, `oy`, scaled by `kx`, `ky`. Its edges bend by `guiglass.refraction` of `src`'s pixels. `guiglass.readfrom()` goes back to reading the canvas being drawn on. `src` is blurred again the first time a panel reads it after each call.
* The glass shader takes a seventh setting, `u[6]`: the offset of the blurred copy's uv (`xy`), 0 unless `guiglass.readfrom` is on.
* `guiglass.push` and `guiglass.motion` take `held` in their options: when it's given, the press holds while it's `true` instead of while a mouse button is down. The touch buttons pass whether a finger is on them.

#### 🪟 Glass Windows

The see-through black boxes behind these menus are now liquid glass windows, the same as the panels right of the mappack menu's lists (the mappack folder tip and the DLC tip): a glass pane with rounded corners, a bright rim and a soft shadow, blurring what's behind it.

* **Online play:** the top bar (your nick, the config number and your card) and the **join game** and **host game** halves.
* **Lobby:** the settings, the player list and the chat. The chat's white outline is gone, since the window's rim takes its place.
* **Player cards** (online play and the lobby's player list) are glass panes with a bright rim, in place of a black box with a white outline. Your own card in the lobby is lighter, as before. They have no shadow, since they sit on a window and the player list cuts them at its edges.
* **Course Maker:** the **Tools** tab's description of the hovered tool. The tab that joined the box to the tool's button is now a small arrow on the window's left edge, pointing at the tool.
* **Options menu:** the window behind every tab (controls, skins, misc., cheat and accessibility). The pages still slide inside it.
* **Utils:** the hub, and the page of every tool in it (**Character Formatter**, **Font Renderer**, **Mappack Creator** and the error page).
* The **Font Renderer**'s text box is now glass too, like the GUI's text inputs, with its rim lit while it's typed in or hovered.
* **Reduce transparency** (accessibility) turns them into plain panes like every other glass panel.
* For anyone working with the GUI code: `guiglass.window(x, y, w, h, alpha)` draws one (target pixels, `alpha` from 0 to 1, 1 by default). It's `guiglass.box` with a 4 pixel radius and a rim strength of 0.55, the same as the mappack menu's panels. Draw it before setting a scissor that's cut to its edges, so its shadow isn't cut off (see **Notices** under **Bug Fixes** below). The lobby's player list draws its window before its scissor for this reason.

#### 🧊 No Liquid Glass Opacity

With **Reduce transparency** in accessibility, panes are no longer fully opaque. Their fill is drawn at 150 of 255 opacity (about 59%), so a little of what's behind them shows through. Before, they were fully opaque (see **No Liquid Glass** under v1.6.0).

* This covers every pane: buttons, checkboxes, dropdowns, text inputs, sliders, scrollbars, right-click menus, popup boxes like the pause menu, notices, the Course Maker's background and the Android touch buttons.
* Coloured panes keep their colour at the same opacity: the red **save** button, the open mappack menu tab, the colour swatches and the portal buttons.
* Nothing behind them is blurred, and there's still no shine or shadow.
* The flat outline is drawn at its own strength, the same as before, so a pane's edge still shows clearly.
* Highlights and dividers on a panel keep their own see-through colour, as before.
* Toggling it still eases over 0.25 seconds, fading the glass out as the pane fades in to its 150.
* For anyone working with the GUI code: the opacity is `guiglass.opaquealpha` (0 to 255) at the top of `guiglass.lua`. Set it to 255 for fully opaque panes again.

#### 🦆 Turning While Ducking

A ducking player on the ground can now turn around. Hold left or right while ducking to face that way, without standing up or moving. Before, ducking locked the way you faced until you stood up again.

* It only works on the ground. Ducking in the air (a duck jump, say) still keeps the way you faced.
* Holding both left and right at once doesn't turn you.
* It doesn't need any nitpick, `mariomakerplayerphysics` included. A player with a portal gun still faces where the gun points, as before.
* It doesn't work as a tanooki statue. Blue Shell Mario still can't turn while in his shell, since left and right don't do anything then.
* With `right` gravity, left and right are swapped the same way they are when walking on the ground.

### 🐛 Bug Fixes

#### 🔔 Notices

* Notices now show their rounded corners. Before, a notice looked like a full rectangle: it was cut exactly to its own edges, which cut off the glass's soft shadow along every side but kept it in the four corners, outside the rounded shape, where it filled them in.
  * The cut now only goes along the top, so a notice still slides out from under the one above it. On the left, the right and the bottom, there's room for the shadow, so it runs all the way round the notice.
  * For anyone working with the GUI code: `guiglass.shadowmargin()` gives how far a panel's shadow reaches past its edges (local pixels). Leave that much room around a panel when cutting it with a scissor, on every side its shadow should show on.

#### 🎩 Player Cards and Hats

* Player cards (online play and the lobby) now show every run frame a character has, in order. Before, they only went through the first three, backwards, whatever the character's `runframes` was. That's how many the default character template has, so a character with more run frames was cut short.
  * The animation still moves on every 0.1 seconds (`runanimationdelay`).
* Hats on player cards are now in their own colours, the same as in the skins menu. Before, every hat but the standard one was tinted with the character's last colourable (usually the skin colour), so hat 24 showed green and beige instead of green and white. The standard hat on its own still takes the first colourable's colour.
  * The card also draws its layers in the skins menu's order: the colourables, then the hats, then the uncoloured layer on top (under the hats for a character with `portalgununderhat`).
* The Course Maker's level screen preview (**Custom** → **Text** → **levelscreen**) now draws the hat at the character's own `idle` hat offset, the same as the real level screen. Before, it always used the default offset, so a character with an offset of its own (Luigi's `[0, 2]`, say) had his hat sitting too low in the preview.
* The level screen, its preview in the Course Maker and the player cards now only draw a hat where the game does:
  * not for a character that can't wear hats (`"hats": false`, which the skins menu shows as **disabled**),
  * and not when the character's hat offset for that pose isn't two numbers: an SE character's offsets, or a pose whose offsets are one per frame without one for that frame. The game leaves the hat off then, but the level screen drew it at the default offset (or stopped with an error).
  * A character's own `hatoffsets` are used for its pose, the same as before: `idle` on the level screen, and `running` for the card's run frame.
* For anyone working with the character code: `characterhatoffset(char, anim, frame)` in `characters.lua` gives the x and y a small character's hats are drawn at, or `nil` when no hat should be drawn. `playercard_step(dt)` in `onlinemenu.lua` moves the cards' animation on for online play and the lobby: `runanimationframe` only counts up (back to 1 at 720720), and each card takes its frame from it with its own number of run frames.

#### 🦝 Raccoon and Tanooki

* The P-speed sound (`raccoonplane.ogg`) now always plays while a Raccoon or Tanooki player is at P-speed or flying. Before, it only started once, at the moment the P-meter filled up. If anything else stopped it after that (an animation's `playmusic`, say, which stops every sound), it stayed silent until you stopped running and built P-speed up again.
  * Each frame, a player at P-speed or flying starts the sound again if it isn't playing. It doesn't come back while the flagpole, a pipe, a size change animation or the end of the level has the player, or once they're dead.
  * For anyone working with the player code: `mario:raccoonplanesoundneeded()` says whether a player should have the sound going. `playraccoonplanesound` is gone.
* Holding down while flying as Raccoon or Tanooki no longer makes the player duck. Ducking was checked whenever the player was on the ground or flying, so holding down during a flight ducked them mid-air. You can only start ducking on the ground now. A player who was already ducking still stands back up during a flight when down is let go.

#### ↔️ Horizontal Gravity Handling

* Walking on walls (purple gel's left and right gravity) now turns the player's hitbox on its side along with the sprite. A hitbox that's `[w, h]` the normal way up is `[h, w]` on a wall. Before, it stayed upright, so a big player on a wall stuck 1.5 tiles out from it sideways and only reached 0.75 tiles along it.
  * The hitbox turns when the gravity changes, keeping the edges the player stands on before and after where they were. Walking from the floor onto a right wall keeps its bottom on the floor and its right side on the wall.
  * Ducking on a wall no longer moves the hitbox down. It shrinks towards the wall instead: its feet stay on the wall, and it stays centred along it. Growing, shrinking and every other size change keep the feet on the wall the same way.
  * The sprite is drawn on the turned hitbox the same way it sits on the hitbox the normal way up, hats, capes and the rest included. Upside-down gravity hasn't changed.
  * For anyone working with the player code: `hitboxhorizontal` says whether `width` and `height` are on their side. `mario:updategravityhitbox()` turns the hitbox to match `gravitydir`, and runs at the start of `mario:update` and again after the physics each frame, so it's turned before the player is drawn. `mario:swaphitbox(hdir, vdir)` turns it, keeping `hdir`'s and `vdir`'s edges in place. `mario:setsize` and `mario:duck` still size the hitbox the normal way up: on a wall they're given it the normal way up, then it's turned back.

#### 🎥 Camera

* Ducking no longer moves the camera, whatever the player's gravity. Every camera follows where the player's hitbox would be if they stood up: the normal camera (scrolling left, right, up and down), `completelycenteredcamera`, `modernmultiplayercamera`, split screen and every camera snap (loading a course, leaving the Course Maker's test, opening the Course Maker).
  * Before, only the centred, modern multiplayer and split screen cameras did this, and only with normal and upside-down gravity. The normal camera followed the ducking hitbox, so ducking could pull it down by three quarters of a tile, and the jump counted as vertical speed for the camera.
  * On a wall, the hitbox stands up away from the wall: left for `right` gravity and right for `left` gravity (see **Horizontal Gravity Handling** above).
  * For anyone working with the camera code: `getunduckedhitbox(p)` now handles every gravity. `getcameraplayer(p)` gives a stand-in for player `p` with the unducked hitbox's `x`, `y`, `width` and `height`; everything else is read from and written to `p`. The normal camera works out the player's vertical speed from `cameraoldy`, its own copy of the unducked `y`, and still sets `oldy` the same as before, since online play reads it too.

## v1.6.0

### 🧩 New Features

#### 🖼️ Custom Mappack HUD

A mappack can now have its own HUD. It's set up in `hudlayout.json`, in the mappack's folder next to its maps and `settings.txt`, and its pictures go in the mappack's `hud` folder.

* Without `hudlayout.json` (or with one that has no elements), the default HUD shows, the same as before.
* By default the custom HUD takes the place of **all** of the default HUD: the name, score, coins, world and time, the multiplayer HUD (every player's lives, health, keys and knockouts along the top), and the collectables, keys, health and neurotoxin timer down the left side. Nothing from the default HUD is drawn under it.
* The custom HUD follows everything the default HUD does: **hud visible**, **hud outline** (and **HUD outline** in accessibility), splitscreen and the levelscreen. It's also behind the main menu while the mappack is selected.
* The daily challenge and the minigames always use their own HUD.
* A `hudlayout.json` or `hud/quads.json` with an error in it shows a red notice instead of crashing. A broken `hudlayout.json` uses the default HUD, and a broken `quads.json` draws every picture whole.
* Any other error in the custom HUD, while it's drawn or in the Course Maker's **custom hud** tab, doesn't crash the game either. It shows a red notice with the error, wrapped over several lines so it fits on the screen. An element that errors is skipped and the rest are still drawn. An error that keeps happening (every frame, say) only shows its notice once, then waits: it only shows again once the error has stopped for half a second (`CUSTOMHUD_ERRORGAP`) and comes back. A different error shows its own notice straight away. One long frame, like a map load, doesn't count as the error stopping. Loading the custom HUD again lets every notice show again.

**hudlayout.json**

It can be written in three ways:

```json
{
    "replacedefault": true,
    "hideextras": false,
    "elements": [
        {"value": "<var=marioscore>", "valuetype": "number", "mindigits": 6, "position": [16, 16]}
    ]
}
```

* `replacedefault`: `true` (the default) leaves out all of the default HUD: the name, score, coins, world and time, the multiplayer HUD, and the collectables, keys, health and the neurotoxin timer. `false` draws the custom HUD on top of the default one, multiplayer HUD and extras included.
* `hideextras`: only does something with `"replacedefault": false`. `true` then leaves out the collectables, keys, health and the neurotoxin timer, while the rest of the default HUD is still drawn under the custom one. With `replacedefault` on, the extras are always left out, so it doesn't matter there.
* `elements`: what's drawn, in order, so later elements are drawn on top of earlier ones.
* `groups`: the settings of the groups elements can be in (see **Groups** below), by name.
* A plain list of elements (`[{...}, {...}]`), or a single element on its own (`{"value": ...}`), works too. Both act as `"replacedefault": true`.
* Any other top-level key is kept when the Course Maker saves the file.

**Elements**

```json
{
    "value": "<var=mariocoincount>",
    "valuetype": "number",
    "localasset": false,
    "position": [24, 16],
    "mindigits": 2,
    "maxdigits": 9,
    "default": 0,
    "round": false
}
```

* `name`: what the Course Maker's element picker calls the element, like `"coins"`. It's only a label, and changes nothing about what's drawn. Left out, the picker calls it **element**.
* `value`: what the element shows.
  * A text, shown exactly as it's written: `"chocolate"` shows `chocolate`. Any value that isn't one of the variables below is a text of its own, whatever it looks like, so `"marioscore"`, `"time"` and `"mariolives[1]"` show those words, not the score, the time or a life count.
  * A variable, as a variable tag, `"<var=key>"`: `"<var=marioscore>"` shows the score, and `"<var=mariolives[1]>"` the 1st item of `mariolives`. The key is written the way the Course Maker takes it (`name`, `var[n1][n2]` or a dotted key), and can go as deep as needed, like `"<var=objects[player][1][key]>"`. Only a whole tag is a variable: a tag with other text around it is a text with a tag in it (see below).
  * A variable as a key written as a list: `["mariolives", 1]` is the same as `"<var=mariolives[1]>"`. A list can't be a text, so it's always a variable.
  * An image name, with `"valuetype": "image"`. For `tickle.png`, put `"tickle"`.
  * An animation number, as `"<animnumber=name>"`: the number the mappack's animations keep under that name (with their **set number** action). The name can have anything in it except `<` and `>`, and `animnumber` can be in any capitals. A number that isn't set yet counts as not existing, so `default` shows.
  * In a text of its own (a `"string"` value that isn't a variable, or **auto** with a tag in it), everything is shown as it's written, except that every `<var=key>` in it is replaced by that variable's value, and every `<animnumber=name>` by that animation number, with the element's `mindigits`, `maxdigits` and `round` on their numbers. A variable that doesn't exist shows nothing, and an animation number that isn't set yet shows `0`. `"coins: <animnumber=coins>, lives: <var=mariolives[1]>"` shows `coins: 12, lives: 4`. Any other `<...=...>` is left as it is.
  * Variables are only read. Functions are never called, and a key that leads to one counts as not existing.
* `valueoffset`: changes a number before it's rounded and shown. It only works on numbers: in a table it's done to every number in it. With the `"string"` or `"image"` type, or `tostring`, it concats instead (see **Concat** below).
  * A number adds itself: `"valueoffset": 2.5` adds 2.5, and `-1` takes 1 away.
  * A method and an amount, in a list: `["add", 2.5]`, `["subtract", 1]`, `["multiply", 2]`, `["divide", 4]`, `["mod", 10]` (the remainder after dividing by 10), `["pow", 2]` (to the power of 2), `["min", 99]` (99 at most) and `["max", 0]` (0 at least). The amount can come first too: `[2, "multiply"]`.
  * A method on its own, for the ones that don't use an amount: `"reverse"` (times -1), `"abs"` (without its minus sign) and `"sqrt"` (the square root).
  * `mod` works the way Lua's `%` does, so the result has the same sign as the amount.
  * `min` and `max` are named after what they do to the value, like Lua's `math.min` and `math.max`: `["min", 99]` keeps the smaller of the value and 99.
  * It's never done to `default`.
  * A result that isn't a real number (dividing by 0, the square root of a negative number, mod 0) shows `default` instead, or nothing without one.
  * The method names don't care about capitals, and an unknown method, or one without its amount, leaves the value as it is.
  * More than one offset goes in a list of offsets, done one after another: `[["multiply", 2], ["add", 1], "abs"]` doubles the value, adds 1, then takes off its minus sign. Each one is written any of the ways above. A list counts as a list of offsets once there's a list in it, so `["multiply", 2]` and `[2, "multiply"]` are still one offset.
  * **Concat:** with the `"string"` type, or `tostring`, the offsets put the text of other values around the value's text instead. A concat is `["concat", {"text": "..."}, where]`: the text is shown exactly as it's written, with its `<var=key>` and `<animnumber=name>` tags put in, and `where` is `"start"` (before the value), `"end"` (after it, and the default) or `"both"` (before and after it). For example, `["concat", {"text": "'s lives: <var=mariolives[1]>"}, "end"]` on `<var=mariocharacter[1]>` shows `mario's lives: 4`.
    * A concat's text can have a colour of its own: `{"text": "...", "color": [255, 0, 0]}`, written the same way as the element's `color` (see **Colours** below). Without one, it's in the element's colour.
    * Concats are done one after another, the same as number offsets, so a later `"start"` goes in front of an earlier one.
    * In a concat's text, a tag's number gets the element's digits and rounding, the same as the value, a table the way the `"table"` type shows it, and text as it is. A variable that doesn't exist, or is `false`, puts in nothing, and an animation number that isn't set yet puts in `0`.
    * Unlike number offsets, concats are done to `default` too, when it shows and isn't empty: on `<var=playername>` with a `default` of `"none"`, `["concat", {"text": "<var=marioworld>"}, "start"]` shows `3none` while there's no player name. A number `default` gets its digits and rounding first, the same as the value. An empty `default` (`""`) stays empty.
    * `["concat", ...]` is always one offset, so a single concat can be written on its own.
    * Number offsets and concats can both be in the same list. Only the concats are used while the value is a string (the `"string"` type or `tostring`) or an image, and only the number offsets otherwise.
    * **Images:** an image's offsets are always concats, and their text is drawn beside the picture instead of being joined to a text: `"start"` on its left, `"end"` on its right and `"both"` on both sides. So `<image>*<coin count>` is an image element with `["concat", {"text": "*<var=mariocoincount>"}, "end"]`, and draws the picture with `*12` right after it.
      * The text is centred up and down on the picture, and touches it with no gap (put a space in the text for one).
      * It's drawn the way a text element is: in the concat's own `color`, or the element's `color`, or the HUD colour without either, with its `outline` (or **hud outline**), and at its `size`, the same as the picture's scale. `align` doesn't line it up on its own: it moves the picture and both texts together (see `align` below).
      * Tags in it work the same as in any concat, with the element's `tags` settings, and the **edit** dropdown lists them.
      * It only shows while the picture does (the value's picture, or the `default` one).
      * The element's place, for its group's shape and the Course Maker's red frame, covers the picture and both texts.
      * The element's `anchor` (or the picture's `quadanchor`) places the picture and both texts together, as one block (see `anchor` below).
* `tostring`: `true` turns the value into its text, then only concats (see **Concat** above): a number still gets its `mindigits`, `maxdigits` and `round` first, and a table is shown the way the `"table"` type shows it. Number offsets aren't done. It makes no difference with the `"string"` type (which always concats) or `"image"`.
* `valuetype`: `"number"`, `"string"`, `"table"` or `"image"`. Left out (**auto**), it's worked out from what's entered, and the element then works exactly as if that type were set:
  * A variable (a whole tag, or a list key) that exists is the type of its value: `"number"` for a number, `"string"` for a text (even one that's all digits, like `"42"`), and `"table"` for a table with a number, a text, or `true` or `false` in it.
  * A variable that doesn't exist (or is `true`, `false` or a table of only tables) stays **unrecognised**, and shows nothing, so `default` shows if there is one.
  * Any other value is a text of its own. A name that a picture has is `"image"`: a picture in the mappack's `hud` folder with `localasset`, or in the game's graphics without it. Anything else is `"string"`, shown as it's written (with any `<var=...>` and `<animnumber=...>` tags in it filled in: `"coins: <var=mariocoincount>"` shows `coins: 5`), with `mindigits` and `maxdigits` on it when it's a plain number and its offsets as concats: `"chocolate"` shows `chocolate`.
  * With a type picked, a text value works with it too: `"5"` with `"number"` is the number 5, so its offsets and rounding work, and `"chocolate"` with `"number"` isn't a number, so `default` shows. A text with `"table"` shows nothing.
  * It's worked out again every frame, so an element can change type as its value does: a value that's a text concats, the same as the string type, and one that's a picture is drawn as one.
  * `"table"` shows every key of a table with its value, as `key:value`, each on its own line (`separator` puts something else between them, and `keyseparator` changes the `:`). Lists and tables with names work the same way: `{"coins": 5, "lives": 3}` shows `coins:5` with `lives:3` on the line under it, and the list `mariolives` (3 lives for player 1 and 5 for player 2) shows `1:3` and `2:5` on two lines. With `"separator": " "`, they're all on one line again, `1:3 2:5`. Number keys come first, smallest first, then names in alphabetical order. Only numbers, text and `true` or `false` are shown: a value that's a table of its own is left out. Numbers in it follow `mindigits`, `maxdigits`, `round` and `valueoffset` one by one.
  * A string's own text with tags in it can have concats too: `"score <var=marioscore>"` with `["concat", {"text": "!"}, "end"]` shows `score 1234!`.
* `localasset`: `true` takes the image from the mappack's `hud` folder. Otherwise it comes from the game's graphics (`graphics/SMB/` first, then `graphics/`).
* `position`: `[x, y]` in game pixels, where 400x224 is the whole screen. They can have decimals, which show at window scales above 1. A negative x or y counts from the right or bottom of the screen, so `[-16, 16]` is 16 pixels from the right edge whatever the screen's width.
* `mindigits`: a number with fewer digits than this is filled with 0s at the start. `2` makes 7 into `07`.
* `maxdigits`: a number with more digits than this loses the extra digits on the left. `9` makes 1234567890 into `234567890`.
  * Both only count the digits before the decimal point, and both leave a minus sign where it is.
  * They work on every number the element shows: the value, a number in the tags of a `"string"` element's own text or of a concat's text (so an image with `*<var=mariocoincount>` and a `mindigits` of `2` shows `*05`), and the `default`. A tag with digits of its own in `tags` uses those instead.
  * Text that's a plain number counts too, like a `"string"` value of `"5"` or a fallback of `"5"`: with `mindigits` at `2`, it shows `05`. Only the digits change, so text like `"3.25"` keeps its decimals (`03.25`), and anything that isn't a plain number (`"5 coins"`) is shown as it is.
* `default`: shown when the value doesn't exist. A key that isn't there, or is `false` (like `mariolives` with infinite lives), counts as not existing. For images, it's the name of another image to use when the first one isn't found.
* `round`: only for numbers.
  * `false` (or left out): no rounding.
  * `true`: regular rounding.
  * `"floor"` or `"ceil"`: always down or always up.
  * A number, like `5`: multiplied by 5, rounded, then divided by 5, so it goes to the nearest fifth.
  * A list, like `[5, "floor"]`: the same, rounded down. `"ceil"` and `"round"` work there too.
* `align`: whether `position` is the element's left edge (`"left"`, the default), its middle (`"center"`) or its right edge (`"right"`). With an `anchor` (below), it lines up each line inside the text instead.
  * **Images:** without an `anchor`, it places the picture sideways the same way, so `"right"` puts the picture's right edge on `position`'s x. Up and down still go by the picture's `quadanchor` (its top, without one). An image with concats is placed as one block, picture and texts together, the same as with `anchor`. An `anchor` always wins over `align`.

A few more fields, which the Course Maker keeps but doesn't show:

* `anchor`: which point of the element sits on `position`, the same values as `quadanchor` below (`"topleft"`, `"center"`, `"bottomright"` and so on).
  * **Images:** which point of the picture. It overrides `quads.json`.
  * It's worked out after the element's offsets: number offsets, concats, `mindigits`, `maxdigits` and `round` are all done first, and the anchor goes by what's left to show. A `5` with `["multiply", 100]` is anchored as `500`, and a `"string"` with a concat is anchored with its concat text included.
  * **Images with concats:** the picture and its concat texts are anchored together, as one block from the left of the `"start"` text to the right of the `"end"` text. With `"anchor": "center"` at `[100, 50]`, a 16 pixel coin with `*05` after it runs from x 80 to 120, so the whole thing is centred on 100, not just the coin. A `quadanchor` from `quads.json` works the same way when there's no `anchor`. An image without concats is placed by the picture alone.
  * **Text** (every type that shows text: numbers, strings, text and tables): which point of the whole text. It's worked out from the text as it's shown, after `mindigits`, `maxdigits` and `round`, so the anchor goes by the digits that are really there. `5` with a `mindigits` of `3` is anchored as `005`, 24 pixels wide: with `"anchor": "center"` at `[100, 50]`, it's drawn from x 88 to 112, and from y 46 to 54.
  * A text with more than one line is anchored as one block, as wide as its widest line and as tall as all its lines. `align` then lines up each line inside that block. Without `align`, each line goes by the anchor's own side: left for `"topleft"`, the middle for `"center"`, right for `"bottomright"`, and so on.
  * Without an `anchor`, a text's top sits on `position`'s y, and `align` places it sideways.
  * Its group's shape, and the Course Maker's red frame, go by where the anchored text really is.
* `color`: the element's colour (see **Colours** below). Text uses the mappack's HUD colour without one, and images are drawn as they are.
* `imagecolor`: images only, the picture's own colour, written the same way. Without one, the picture takes the element's `color`, and without that it's drawn as it is. The picture's concat texts never take it.
* `size`: how big text is, or how much an image is scaled. 1 by default.
* `outline`: `true` or `false`, to outline this text or not, whatever **hud outline** says.
* `showif`: a variable key (or an animation number tag). The element is only drawn while it exists and isn't `false`, `0` or empty. For example, `"showif": "objects.player.1.key"` only shows a key counter while you have a key.
* `if`: rows the element has to pass to be drawn, joined with `and` and `or` (see **Conditions** below). An element with both `showif` and `if` needs both to pass.
* `separator`: what goes between a table's items. A new line by default, so each item is on its own line.
* An element shows at most its first 22 lines (`CUSTOMHUD_MAXLINES`), as many as fit on the screen. A table stops being turned into text once it has 22 lines, so a huge one (a class with hundreds of fields, say) doesn't lag the game: only what can be seen is worked out and drawn. Only the characters of a line that can be on the screen are drawn too, so a line far wider than the screen, or one below it, costs nothing for the part that isn't seen.
* A text with more than one line (a table, one item a line) is drawn a line at a time, 10 pixels apart (times `size`). With `align`, each line is lined up on its own: `"center"` centres every line on `position`, and `"right"` ends every line there.
* `keyseparator`: what goes between a table's keys and their values. `:` by default.
* `group`: the name of the group the element is in (see **Groups** below).
* `tags`: settings of their own for the tags in the element's texts (a string's own text, and its concats' texts), so each `<var=...>` and `<animnumber=...>` in them can be shown its own way. It's a table by tag, and each tag can have `valueoffset` (number offsets), `mindigits`, `maxdigits`, `default` and `round`, which work the same as the element's, on that tag's value, and `color`, the tag's own colour:

  ```json
  {
      "value": "coins <var=mariocoincount>  score <var=marioscore>  stars <animnumber=stars>",
      "valuetype": "string",
      "tags": {
          "<var=mariocoincount>": {"mindigits": 2},
          "<var=marioscore>": {"mindigits": 6},
          "<animnumber=stars>": {"valueoffset": ["add", 1], "default": "none"}
      }
  }
  ```

  * A tag is written in `tags` with `var` or `animnumber` in lowercase and no spaces around what's in it: `<Var= mariolives[1] >` in the text uses the settings under `"<var=mariolives[1]>"`. Every use of the same tag in the element shares them.
  * A tag with settings uses only its own digits and rounding, not the element's (or, in a concat, the value's).
  * A `default` shows when the tag's value doesn't exist: a variable that isn't there, or an animation number that isn't set. Without one, a variable shows nothing and an animation number shows `0`, the same as a tag without settings.
  * A tag's offsets are always number offsets.
  * A tag's `color` (see **Colours** below) goes over the colour of the text it's in: the element's, or its concat's. A tag with only a `color` still gets the element's digits and rounding (or its concat's value's), the same as a tag without settings.

**Conditions**

An element's `if` decides when it's drawn. It's a list of rows, with `"and"` or `"or"` between them:

```json
{
    "value": "*<var=mariocoincount>",
    "valuetype": "string",
    "position": [16, 16],
    "if": [
        ["<var=mariocoincount>", "greater", 10],
        "and",
        ["<var=mariolives[1]>", "exists"],
        "or",
        ["<animnumber=bonus>", "equal", 1]
    ]
}
```

* Each row is `[value, operator, compare]`.
* **Values only:** both sides are written the same way as an element's `value`. A whole `<var=key>` or `<animnumber=name>` tag (or a key written as a list, like `["mariolives", 1]`) is a variable, and anything else is a text or number of its own. So `["<var=playername>", "equal", "mario"]` compares the player's name with the text `mario`, and `["<var=mariolives[1]>", "less", "<var=mariolives[2]>"]` compares two variables.
* The operators:
  * `equal` and `notequal`.
  * `greater`, `less`, `greaterequal` and `lessequal`.
  * `exists` and `notexists`. These have no compare, so their row is just `[value, operator]`.
* The operators can also be written as `=` (or `==`), `!=` (or `~=`), `>`, `<`, `>=` and `<=`. Capitals, spaces and `_` don't matter, so `"not equal"` and `"Greater_Equal"` work too. Files saved by the Course Maker always use the names above.
* How rows are tested:
  * Two numbers, or texts that are plain numbers, are compared as numbers: `"10"` equals `10`, and `9` is less than `10`.
  * Otherwise, `equal` and `notequal` compare the two texts exactly, capitals included (`true` and `false` count as the texts `"true"` and `"false"`). `greater`, `less`, `greaterequal` and `lessequal` are false for anything that isn't two numbers.
  * `exists` is true while the value is there and isn't `false`, the same as what counts as existing for `default`. An animation number that isn't set yet doesn't exist. `notexists` is the opposite.
  * A side that doesn't exist, or holds a table, is never equal to, greater than or less than anything, so only `notequal` is true for it.
* **and and or:** `and` goes before `or`, the same as in Lua. The rows are split into groups at every `or`, and the element shows when every row of any one group passes. So `a and b or c` is `(a and b) or c`, and `a or b and c` is `a or (b and c)`. `&&` and `||` work in place of `and` and `or`.
* **Grouping:** `"("` and `")"` tokens group rows and override the and/or precedence. For example `["(", ["<var=a>", "equal", 1], "or", ["<var=b>", "equal", 2], ")", "and", ["<var=c>", "equal", 3]]` is `(a or b) and c`. In the Course Maker each if row has **(** and **)** buttons for an open or close count (left click steps up with no upper limit; right click steps down by 1 and does nothing when the count is already 0; Ctrl+right click clears it to 0). Multiple opens or closes on one row are written as repeated `"("` / `")"` tokens.
  * A bracket button with a count grows to show it. The open bracket's count goes on its right, so two opens read `(2`, and the close bracket's count goes on its left, so two closes read `2)`. Without a count, it's just `(` or `)`.
  * The open brackets share a column as wide as the widest of them, and each sits at the right of it, against its row's value field. The close brackets share one too, and each sits at the left of it, against the compare field. So a bracket grows away from its expression, the value, operator, compare, **x**, **↑** and **↓** of every row move along to make room, and the rows stay lined up. Once the counts go back down, everything moves back.
* Two rows with nothing between them are joined with `and`. A single row can be the whole of `if`: `"if": ["<var=hudkeys>", "greater", 0]`.
* A row with an empty value, or with an operator that isn't one of the above, is left out. An element without any rows is always shown.
* `{"value": ..., "operator": ..., "compare": ...}` works as a row too. The Course Maker saves it as a list.
* An element hidden by its `if` is left out of its group's shape, the same as one hidden by `showif`.

**Colours**

Each part of an element can have a colour of its own: the element itself (`color`), an image's picture (`imagecolor`), each concat's text (its `color`, next to its `text`) and each tag (its `color`, in `tags`). They're all written one of two ways:

* Its own numbers: `[r, g, b, a]`, each from 0 to 255. Every part that's left out (or isn't a number) is 255, so `[255, 0, 0]` is solid red and `[null, 128]` is a light pink. Numbers under 0 or over 255 are kept inside that range. A colour with no numbers at all counts as no colour.
* A variable: a whole `<var=key>` tag, like `"<var=mariocolors[1][1]>"` (player 1's first colour), or a key written as a list, `["mariocolors", 1, 1]`. Its value has to be a list of 3 or 4 numbers, `[r, g, b]` or `[r, g, b, a]` (a left out `a` is 255), and it's read every frame, so the colour changes as the variable does. A variable that isn't there, or holds anything else (a number, a text, a list of 2), counts as no colour.

Without a colour of its own, each part takes the colour of what it's in: a tag takes its concat's (or the element's), a concat takes the element's, and the element takes the HUD colour (text) or none (a picture, drawn as it is). The **Low time warning** on `<var=mariotime>` only replaces the element's colour, so a tag or concat with a colour of its own keeps it.


A text showing `<var=mariotime>` (or `<var=hudtime>`) turns red and pulses with **Low time warning** (accessibility), the same as the default HUD's timer.

**Groups**

Elements with the same `group` are a group. A group can have a shape behind its elements, with a heading on top, set in the top-level `groups` by the group's name:

```json
{
    "groups": {
        "status": {"shape": "glass", "heading": "status", "headinganchor": "center", "padding": [4, 2]},
        "scores": {"shape": "rounded", "padding": 3, "color": [0, 0, 64, 160], "animated": false}
    },
    "elements": [
        {"value": "*<var=mariocoincount>", "valuetype": "string", "position": [16, 16], "group": "status"},
        {"value": "lives <var=mariolives[1]>", "valuetype": "string", "position": [16, 26], "group": "status"}
    ]
}
```

* `shape`: `"none"` (the default: no shape), `"rectangle"`, `"rounded"` (a rectangle with rounded corners) or `"glass"` (liquid glass, the same as the menus').
* `radius`: the `"rounded"` shape's corner radius, in game pixels. 4 by default (`CUSTOMHUD_GROUPRADIUS`). It can have decimals, which show at window scales above 1. It's never less than 0, and never more than half the shape's width or height, so a big one (like `100`) makes the short sides fully round. The other shapes don't use it: `"rectangle"` always has square corners, and `"glass"` keeps its own corners.
* `anchor`: `"left"` (the default), `"center"` or `"right"`. It says which side of the group's shape stays on its elements when a long heading (below) makes the shape wider than them.
  * `"left"` keeps the shape's left side on the elements and grows it to the right, `"right"` keeps its right side on them and grows it to the left, and `"center"` grows it the same amount both ways.
  * It never moves the elements. Every element is where its own `position`, `align` and `anchor` put it, in a group or not, and the shape goes around their red frames (the same frames the Course Maker shows).
  * Without a heading, or with one no wider than the elements, it does nothing: the shape fits the elements.
  * To line elements up, give them the same x with the same `align` or `anchor`.
* `heading`: a line of text at the top of the shape, above the group's elements. It uses the HUD's colour and outline, and `<var=...>` and `<animnumber=...>` tags work in it.
  * A heading wider than the group's elements makes the group wider, so the shape always fits it.
  * It's measured every frame, after its tags are filled in, so the group grows and shrinks with a heading whose numbers get more digits or fewer. A heading no wider than the elements leaves the group as wide as they make it.
  * The extra width goes on the side away from the group's `anchor` (above): on the right for `"left"`, on the left for `"right"`, and half on each side for `"center"`. The elements don't move: only the shape grows around them.
* `headinganchor`: `"left"` (the default), `"center"` or `"right"`. Where the heading sits along the top of the group's shape, inside the padding: at its left edge, in its middle, or at its right edge. It only places the heading: which way a long heading widens the shape is the group's `anchor`. So a heading can sit on the right of a group that grows to the right (`"anchor": "left"` with `"headinganchor": "right"`), for example.
* `padding`: `[w, h]`, the game pixels of room between the elements and the shape's left and right sides (`w`) and its top and bottom (`h`). A single number is both.
* `color`: `[r, g, b]` or `[r, g, b, a]`, from 0 to 255. It's the fill of a rectangle or a rounded one (black, half see-through, by default), or the tint of the glass.
* `animated`: `true` (the default) or `false`. Whether the shape eases and fades when its elements start or stop showing (see **Easing** below). With `false`, the shape is always exactly where its elements put it: it jumps to its new size, and appears or disappears at once, heading and all. Only `false` is written to the file, so a layout without it is animated.
* The shape goes around every element of the group that shows, from the left of the leftmost one to the right of the rightmost (or wider, for a long heading), and from the top of the highest to the bottom of the lowest, with the heading and padding added. Elements hidden by `showif`, or with nothing to show, are left out, and a group with none showing draws nothing.
* Shapes are drawn behind every element. To know where the elements go first, the HUD works out every element's place without drawing it, draws the shapes, then draws the elements.
* **Easing:** when one of a group's elements starts or stops showing (its `showif` or `if` changes, or its value appears or goes away), the shape eases from where it was drawn to its new size and place, with `ease_out_quad` over 0.25 seconds (`CUSTOMHUD_GROUPEASETIME`). A group with `"animated": false` skips all of this, fading included.
  * The heading moves with the shape while it eases.
  * When the group's last element stops showing, the shape shrinks into its middle and fades out, heading and all. When an element of a group that wasn't showing starts showing, the shape grows out of the middle of where it goes and fades in.
  * A change in the middle of an ease starts a new one from wherever the shape had got to, so it never jumps.
  * Only elements starting or stopping showing ease the shape. Anything else that changes its size (a number getting another digit, a longer heading, a new padding) still changes it straight away.
  * The time it takes is real time, so it eases while the game is paused too.
  * With **Reduce motion** (accessibility), the shape goes straight to its new size, and only the fading in and out is kept.
  * Turning `animated` off in the middle of an ease stops it there: the shape goes straight to where it's going. Turning it back on doesn't ease anything until an element next starts or stops showing.
  * Loading a mappack's custom HUD (or **refresh data**) shows every group where it goes, without easing.
* A group name used by elements doesn't need settings: without any, it draws nothing. A group with settings doesn't need elements either, and is kept when the Course Maker saves.

**Extra values**

Some things the default HUD shows aren't a single variable, so they can be used as keys too, in a tag like any other variable (`<var=hudtime>`):

* `hudworld`: the world as the default HUD shows it, with letters for worlds over 9 when **use letters for worlds over 9** is on.
* `hudtime`: the time left, rounded up.
* `hudlives`: player 1's lives.
* `hudkeys`: player 1's keys.
* `hudhealth`: player 1's health.

**Animated images**

`quads.json` in the `hud` folder splits pictures into frames. Pictures without an entry are drawn whole.

```json
{
    "coinspin": {
        "quadanchor": "center",
        "quadsize": [8, 8],
        "quads": [
            [0, 0],
            [8, 0],
            [16, 0],
            [24, 0]
        ],
        "quadtime": 0.05
    }
}
```

* Each key is an image name, without `.png`.
* `quadanchor`: which point of the frame sits on the element's `position`: `topleft` (the default), `topcenter`, `topright`, `leftcenter`, `center`, `rightcenter`, `bottomleft`, `bottomcenter` or `bottomright`.
* `quadsize`: `[w, h]` of every frame.
  * Like a custom enemy's `quadcount`, the picture has to split into whole frames: its width has to divide by `w` and its height by `h`, with nothing left over. Both have to be whole numbers above 0.
  * If they don't, a red notice says which picture it is and gives both sizes (`image width for coinspin (30) not divisible by quadsize (8)`), and the picture is drawn whole. Its `quadanchor` still works.
  * Without a `quadsize`, nothing is checked.
* `quads`: the top left corner of each frame, `[x, y]`. A frame can have its own size too: `[x, y, w, h]`.
* `quadtime`: how many seconds each frame lasts. Left out, it's 0.1. `0` keeps the first frame.
* An entry with only `quadanchor` keeps the picture whole, but anchored.
* The animation stops while the game is paused, like the coin animation.

#### 🛠️ Custom HUD in the Course Maker

The **Text** tab in **Custom** has a new **custom hud** tab, after **levelscreen**.

* The dropdown at the top picks an element. Each one is listed by its place in the list and its **name**: `1 coins`, or `2 element` for one without a name. Next to it, **+** adds a new one after it, **x** deletes it, and **↑** and **↓** move it up and down the list. Elements lower in the list are drawn on top.
* Holding **Ctrl** while pressing **+** duplicates the selected element instead of adding an empty one. The copy has everything the element has (its value, type, offsets, position, digits, fallback, rounding, tags, group and the rest), goes right after it in the list, and is selected, with a notice saying which element was duplicated. Without an element selected, **Ctrl** and **+** adds an empty one, the same as **+**.
* A new element starts empty: no name, no value, no offset, **auto** type, aligned left, at (0, 0), no digits, no fallback and no rounding. It doesn't show anything until it has a value.
* **type** lists **auto**, **number**, **string**, **table** and **image**.
  * With **auto** picked, its header shows the type the value is detected as, in light blue (**number**, **string**, **table** or **image**), and just **auto** while it's unrecognised. The list itself always says **auto**.
  * The fields go by the detected type too: a value detected as a text or a picture gets concat rows, and one detected as a picture has **convert to string** greyed out.
* Under it are the selected element's fields: **name**, **edit**, **value**, **convert to string**, **offset**, **type** and alignment, **pos** (x and y), **digits** (min and max), **fallback** (the `default`) and **round**, with the step after the `*`. The **round** list opens upwards, since it's at the bottom of the panel.
* The tab has two modes, switched with the button at the bottom right of the editor's frame. It reads **preview hud** in creator mode and **edit hud** in preview mode.
  * **Creator mode** is where the tab starts. The element editor (the picker and every field under it) fills the editor's whole frame, the full width of the panel. The bottom bar has **save hud** and **local asset** (`localasset`).
  * **Preview mode** replaces the element editor with the live preview, as big as fits in the frame and centred across it, with the hint under it on one line. **hide default hud** (`replacedefault`) sits above the preview, at the top left of the frame. On the bottom bar, **open folder** and **refresh data** take the place of **save hud** and **local asset**. The editor's fields are switched off while it's hidden, so nothing hidden can be clicked or typed into.
  * In a language whose **open folder** and **refresh data** are too long to fit beside the mode button, **refresh data** goes to the top right of the frame instead, across from **hide default hud**.
  * Switching modes keeps everything as it is: the selected element, unsaved changes and the editor's scroll. Changes made in preview mode (moving an element, or **hide default hud**) are unsaved changes too: a red `*` shows before **edit hud** while there are any, and **save hud** saves them once you're back in creator mode.
  * The labels are the `"preview hud"` and `"edit hud"` keys in the language files, translated into every language the game has.
* The fields scroll, so there's room for as many offsets as you like. The element picker above them and **save hud** under them stay where they are.
  * A scrollbar on the right of the fields shows where you are. Its handle is as tall as the part that shows, and at least 30 pixels, the same as a long dropdown's. Drag it to scroll.
  * The mouse wheel scrolls the fields while the mouse is over them, the same way a long dropdown's list scrolls: 100 screen pixels a notch (`DROPDOWN_WHEEL_PIXELS`), sliding there in up to 0.2 seconds. While a dropdown or the value field's suggestions are open, the wheel goes to them instead.
  * Fields scrolled out of view are cut off at the edges of the scrolling part, and can't be clicked there.
  * Sideways wheel turns (a touchpad, or a wheel that tilts) never count as a click anywhere in the tab, so they can't press a button or pick an option from an open dropdown.
  * When something in the fields is wider than the column (a concat row, whose entry is as wide as the value field), a sideways scrollbar shows along the bottom of the fields, and the fields end just above it. It works the same as the one on the right, with its handle as wide as the part that shows (at least 30 pixels), easing to its new width when that changes. It's inside the editor's frame, along its bottom edge: it runs from where the labels start to just before the scrollbar on the right, and the fields are cut off just inside the panel's border, so neither goes over it. Scroll sideways with a touchpad or a wheel that tilts, or hold **Shift** and use the mouse wheel, over the fields or over the scrollbar. Everything in the fields moves with it, labels included. Once nothing is wider than the column, it goes, and the fields scroll back to their left edge.
* **edit**, at the top of the fields, picks what the formatting fields (**offset**, **digits**, **fallback** and **round**) are for: **element** (the element itself, the default), or one of the element's tags.
  * It lists every `<var=...>` and `<animnumber=...>` in the element's texts (the value with the string type, and every concat row's entry), in the order they're written, once each. After them come any tags that still have settings but aren't written anywhere now, so their settings can be seen and cleared.
  * Picking a tag fills the formatting fields with that tag's settings (or leaves them empty while it has none), and everything typed in them goes to the tag. The offset rows are number rows for a tag, whatever the element's type. **name**, **value**, **convert to string**, **type**, alignment, **pos** and **local asset** are the element's own, so they're greyed out, and can't be used, until **element** is picked again.
  * A tag with nothing set is left out of `tags` when it's saved, and an element whose tags have nothing set has no `tags` at all.
  * Picking another element goes back to **element**. So does taking the tag out of the text while it has no settings.
  * Its label is the new `"customhud edit"` key, and **element** is the new `"element"` key in the language files, translated into every language the game has.
* **name**, at the very top of the fields, is the element's `name`. It takes up to 30 characters. Leaving it empty (or only spaces) takes the name off, and the picker says **element** again. A duplicated element keeps its name, and the duplicate notice says it. Its label is the new `"name"` key in the language files, translated into every language the game has.
* **convert to string**, under **value**, is the `tostring` checkbox. It sits at the left edge, under the labels, so its whole label fits in every language. It's greyed out, and can't be used, while the type is **string** (whose offsets always concat) or **image**. Its label is the `"stringify"` key in the language files, translated into every language the game has. A language file without it (an older copy in the save folder, say) shows it in English.
* **offset** has a row for each offset, done one after another from the top. Each row is a dropdown of the methods (**none**, **add**, **subtract**, **multiply**, **divide**, **reverse**, **abs**, **sqrt**, **mod**, **pow**, **min** and **max**), the amount after it, and **x** to take the row out. The amount only shows for methods that use one.
  * **x** takes out only that row's offset. The rows under it, and every field under them, glide up into the gap, easing out over 0.25 seconds (`CUSTOMHUD_OFFSETSLIDETIME`). They keep what's in them, including an amount you're typing. With **Reduce motion** (accessibility), they move up straight away.
  * **+** under the rows adds a new row at the end, on **add**.
  * **x** on the only row left empties it, back to **none**, so there's always a row to start from.
  * Rows on **none** are left out when it's saved.
  * With the **string** type, or **convert to string** ticked, each row is a concat instead: the entry, as wide as the value field, then a **start**, **end** or **both** dropdown for where its text goes, then **x**. **+** adds an empty one on **end**. A row with an empty entry is left out when it's saved.
    * What's typed in the entry is added exactly as typed: spaces, quotes and all. Nothing in it is read as a variable, so `'s lives`, `lives`, `: ` and `" "` are all just text.
    * Variables go in it as tags: `<var=key>`, with the key written the same way as in the value field (`playername`, `mariolives[1]`...). `<animnumber=name>` puts in an animation number. Tags can go anywhere in it, as many as you like: `'s lives: <var=mariolives[1]>`.
    * The entry has **autocomplete** (see below): it suggests variables for the word at the end of what's typed, and picking one turns that word into a `<var=...>` tag.
  * Switching between the two (changing the type to or from **string**, or ticking or unticking **convert to string**) changes which offsets the rows show. The other kind are kept, and come back when you switch back.
  * With the **image** type, the rows are concats too, and their text is drawn beside the picture (see **Images** under **Concat** above). **convert to string** stays greyed out, since an image's offsets always concat.
  * One offset is saved the shortest way: **add** as just the amount, **reverse**, **abs** and **sqrt** as their name, and the rest as `["method", amount]`. More than one are saved as a list of lists, one for each: `[["multiply", 2], ["add", 1], ["abs"]]`. A concat is always saved as `["concat", key, where]`, with its key the same way as the value's.
* The value field keeps exactly what's typed in it, as a text. Only a whole `<var=...>` or `<animnumber=...>` tag is a variable, and it's saved as the tag (spaces around it are taken off). `chocolate`, `marioscore`, `mariolives[1]` and `objects.player.1.key` are all saved as text, and shown as it.
  * Inside a tag, indexed keys are typed as `var[n1][n2][n3]`: `<var=mariolives[1]>` or `<var=objects[player][1][key]>`. A part is a number when it looks like one, and a name otherwise. Quotes make it a name whatever it looks like: `var["1"]` is the name `"1"`.
  * A key written as a list in the file (`["mariolives", 1]`) shows in the field as its tag, `<var=mariolives[1]>`, and stays a list in the file until the field is changed.
* The value field has **autocomplete**. While you type in it, a list of suggestions opens under it, with the same animation as a dropdown list: it pops out of the field with a jelly, each row pops in after the last, and it shrinks away the same way when it closes.
  * Typing a name suggests the game's variables, along with the extra values (`hudworld` and the rest), but only the ones whose value the selected **type** can show. Names that start with what you've typed come first, then, from 2 letters on, names that have it anywhere in them.
    * **number:** numbers, and text that's a number.
    * **string:** numbers, text, and `true` or `false`.
    * **table:** tables that have a number, a text, or `true` or `false` in them (a table of only tables shows nothing).
    * **auto**: numbers, text and tables (not `true` or `false`, which **auto** doesn't recognise).
    * A concat row's entry: numbers, text, `true` or `false`, and tables.
    * A table the type can't show is still suggested when something it can show is inside it, up to 3 levels down, so `mariolives` is suggested for **number** on the way to `mariolives[1]`. The keys inside a table are filtered the same way.
    * Classes and libraries are never suggested.
    * Empty tables are skipped while it looks inside a table, and don't count towards how much of it is looked at, so `objects`, with over 150 lists (most of them empty), is still suggested. After `objects[`, only the lists with something in them right now are suggested, since an empty one has nothing to show.
  * After a `[`, it suggests the keys of the table so far: every index of a list first, then its names. `objects[player][1][` lists what player 1 has.
  * Each suggestion shows what it holds right now in grey on the right: a number, a text in quotes, `true` or `false`, `[4]` for a list of 4, or `{}` for a table.
  * A suggestion too long for its row runs past its edge and fades out there, over 8 game pixels (`CUSTOMHUD_FADEWIDTH`), only at an edge it runs past. It doesn't show its value in grey.
    * Hovered for more than a second, it scrolls right at 8 game pixels a second (`CUSTOMHUD_MARQUEESPEED`) until its end shows, waits exactly 2 seconds (`CUSTOMHUD_MARQUEEWAIT`), scrolls back to its start, waits 2 seconds again, and so on while it's hovered. The left fade grows in as it leaves its start, and the right one goes as its end comes into view.
    * Once it isn't hovered, it eases back to its start (`ease_out_quad`) over 0.25 seconds (`CUSTOMHUD_MARQUEEREVERTTIME`). Hovering it again waits a second, then carries on right from where it is.
  * With **local asset** ticked, it suggests the pictures in the mappack's `hud` folder, whatever the type, since a local asset is always a picture. With the image type and **local asset** unticked, it suggests the pictures in the game's graphics.
  * Typing `<` starts an animation number tag. While it's typed (`<`, `<anim`, `<animnumber=co`...), the list shows `<animnumber=name>` for every animation number the mappack's animations use: the names in their **set number** actions, **if number** conditions and **when number** triggers, along with any that's set right now. Names starting with what's typed after the `=` come first, then (from 2 letters on) names that have it anywhere in them. Each one shows its number right now in grey, when it's set.
    * In the value field, the tag is the whole field. With the string type and in a concat entry, it can come after any text: `coins: <anim` suggests tags, and putting one in keeps `coins: ` before it.
    * Animation numbers are suggested for every type that shows numbers: **auto**, **number**, **string** and concat entries. Not for **table** or **image**, or with **local asset** ticked.
  * With the string type, and in a concat row's entry, what's typed is shown as it is, but autocomplete still works on the end of it:
    * The word before the cursor (letters, numbers and `_`) gets variable suggestions, the same ones **auto** gets. `'s lives` suggests `mariolives` and `hudlives`.
    * Picking one (clicking it, or **Tab**/**Enter**) replaces that word with `<var=name>`, closed straight away, even for a variable that holds a table: `x mariochar` becomes `x <var=mariocharacter>`.
    * To go into a table, type `[` before the tag's `>`: with the cursor right after the `[` in `<var=mariocharacter[>`, it suggests the list's keys, and picking `1` makes it `<var=mariocharacter[1]>`. Any tag the cursor is in gets suggestions this way, closed or not.
    * Nothing is suggested for a word right after `<`, since that's a tag's name being typed.
  * Suggestions come from what's typed before the cursor, so the cursor can be put anywhere in the text to get them. Putting one in replaces what it was for and keeps the text after the cursor, apart from the rest of the tag (or word) the cursor was in, so nothing is doubled. The cursor then goes right after what was put in.
  * The highlight works the same as in a dropdown list: it's on the suggestion under the mouse, or the one picked with **Up** and **Down** until the mouse moves. With the mouse off the list and nothing picked with the keys, nothing is highlighted.
  * **Up** and **Down** go on from the highlighted suggestion and wrap around at the ends. With nothing highlighted, **Down** starts at the first suggestion and **Up** at the last. **Enter** then puts it in.
  * **Tab** puts in the highlighted suggestion, or the first one when nothing is highlighted. **Escape** closes the list until the text changes. Clicking a suggestion puts it in too, and the field keeps typing either way.
  * The list only opens while its entry is in view in the scrolling fields. A concat entry's list is as wide as the value field's, so it runs on past the narrower entry.
  * In the value field too, picking a variable puts it in as a tag, `<var=mariocharacter>`, whether it was typed as a name, as a key (`mariolives[`) or in a tag. Go into it the same way, with `[` before its `>`. A value typed by hand without a tag (`mariolives[1]`) is just text (see above), so a variable needs its tag, or picking from the suggestions.
  * The value field takes up to 100 characters, and a concat row's entry up to 200, so there's room for a few tags.
  * Up to 8 suggestions show at once. The rest scroll exactly like a long dropdown list's options:
    * While the list is open and can scroll, the mouse wheel scrolls it wherever the mouse is: 100 screen pixels a notch (`DROPDOWN_WHEEL_PIXELS`, less with a fine wheel or touchpad), sliding there on an ease-in-out curve in up to 0.2 seconds. A notch mid-slide moves the target further at the speed the list already has. A list that can't scroll leaves the wheel to the fields.
    * The wheel lets go of the suggestion picked with the keys. The list scrolls by the pixel, so a suggestion can be cut in half at an edge.
    * The liquid glass scroll bar on its right runs its whole height, with a handle as tall as the part that shows (at least 30 pixels). Drag the handle to scroll. Clicking elsewhere on the bar does nothing.
    * Up and Down jump to the next suggestion, scrolling just enough to show it. While the list scrolls under the mouse, the suggestion under it is highlighted.
  * The highlight glides and fades the same as in a dropdown, so it trails a little behind while the list scrolls.
* Under **pos** are the element's **if** rows (see **Conditions** above):
  * Each row is `[value][operator][compare][x]`. The value and compare fields have **autocomplete**, the same as the value field: they suggest variables (numbers, text, and `true` or `false`, and the tables that lead to them) and animation numbers, and picking one puts it in as a tag.
  * The operator dropdown shows `=`, `!=`, `>`, `<`, `>=` and `<=`, then **exists** and **not exists**. With **exists** or **not exists** picked, the compare field goes away.
  * The first row is labelled **if**. Every row after it starts with an **and**/**or** dropdown where the labels go, so you can switch how it's joined at any time.
  * **+ and** and **+ or**, under the rows, add a new row at the end, joined with **and** or **or**.
  * A faint line goes across above every row that starts with **or**, so you can see where each group starts. Every group's rows all have to pass, and any one group passing shows the element.
  * **x** takes its row out, and the rows under it glide up into the gap, the same as an offset row (straight away with **Reduce motion**). **x** on the only row left empties it. If the first row is taken out, the new first row's **and**/**or** is hidden and doesn't count.
  * A row with an empty value is left out when it's saved, and an element with no rows left has no `if`. A compare that's a plain number is saved as a number. A variable is saved as its tag, so a key written as a list in the file (`["mariolives", 1]`) is saved as `<var=mariolives[1]>` the next time the element is changed.
  * The operator dropdown is as wide as its longest entry in the open language, so the column scrolls sideways a little to show the compare field and **x**, the same as for a concat row.
  * The rows are greyed out, and can't be used, while a tag is being edited.
  * Their labels are the new `"if"`, `"and"`, `"or"`, `"exists"` and `"not exists"` keys in the language files, translated into every language the game has.
* Under the **if** rows is the element's colour:
  * **color** picks which part the colour fields are for: **element** (the default), **picture** for an image, **concat 1**, **concat 2** and so on for every concat row with something in it (with the **string** or **image** type, or **convert to string**), and every tag of the element, the same ones the **edit** dropdown lists. Picking another element goes back to **element**, and so does taking away the part the fields were for (deleting its concat row, say). Its labels are the existing `"element"` key and the new `"picture"` and `"concat"` keys in the language files, translated into every language the game has.
  * **variable color**, under it at the left edge, picks how the colour is written. Its label is the new `"variable color"` key, translated into every language the game has.
  * Unticked, the row under it is **rgba**: four fields for red, green, blue and alpha, from 0 to 255. A field left empty is 255 (once any of them has a number), and with all four empty the part has no colour.
  * Ticked, the row is **value** (the new `"customhud colour value"` key): one field for the variable, with **autocomplete** that only suggests lists of 3 or 4 numbers (and the tables that lead to them, like `mariocolors`). Picking one puts it in as a `<var=...>` tag, and a key typed without a tag gets one when it's saved.
  * Switching between the two keeps what's in the other kind's fields until the next part or element is picked.
  * A colour that's only looked at isn't rewritten: an `[r, g, b]` from the file stays `[r, g, b]` until one of the fields is changed. Then it's saved as `[r, g, b, a]`.
  * A concat row's colour stays with its row: taking out a row above it moves the colour up with it.
* Under the colour are the element's group and that group's settings:
  * **group** is the element's `group`. It has **autocomplete** too: every group name there is (every group with settings, and every group an element is in), with how many elements are in each in grey. With nothing typed, it lists them all. Picking one puts it in.
  * **radius**, under **shape**, is the group's `radius`: the corner radius of the **rounded** shape. Left empty, the corners use the default (4). It's greyed out, and can't be used, while the shape is anything else, but a radius already set is kept for when the shape is **rounded** again. Its label is the new `"radius"` key in the language files, translated into every language the game has.
  * **shape**, **radius**, **anchor** (**left**, **center** or **right**, under **radius**), **heading** and **padding** (w and h, after the `x`) are the group's, not the element's, so every element in the group shares them: changing them changes the group's shape around all of them. Typing another group name fills them with that group's settings.
  * **anchor** is the side a long heading widens the shape from (see **Groups** above). It never moves the elements.
  * **animated shape**, under **padding** at the left edge (like **variable color**), is the group's `animated`. Ticked (the default), the shape eases and fades when its elements start or stop showing. Unticked, it snaps. It's greyed out without a group, like the group's other settings, and the change shows straight away in the preview and counts as an unsaved change.
  * The **heading** row starts with a **left**, **center** or **right** dropdown for `headinganchor`, with the heading's text box after it, in the rest of the row. It's 6 characters wide, the same as the **anchor** dropdown above it, and **left** isn't written to the file, the same as **anchor**. Its list opens downwards over **padding**, and the **anchor** list above it opens over it. It shows the same **left**, **center** and **right** as **anchor**, and the row keeps its **heading** label, so nothing new was added to the language files.
  * They're greyed out, and can't be used, while **group** is empty. A group left with nothing set is taken out of `groups` (unless it has a `color`, which only the file sets).
  * **group** and the group's settings are greyed out while a tag is being edited, like the element's other fields.
  * Their labels are the new `"group"`, `"shape"`, `"anchor"`, `"heading"`, `"padding"` and `"animated shape"` keys in the language files, translated into every language the game has. **animated shape** has a key of its own, since the existing `"animated"` key (for animated backgrounds) is shortened to fit in some languages. A language file without it (an older copy in the save folder, say) shows it in English.
* Changes show straight away, in the preview and in the course behind the editor. Nothing is written until **save hud** is pressed. A red `*` next to it means there are unsaved changes.
* **hide default hud**, in preview mode, is `replacedefault`. With it ticked, every part of the default HUD is left out: the multiplayer HUD, and the collectables, keys, health and neurotoxin timer too.
* **open folder**, in preview mode, opens the mappack's `hud` folder, and makes it if it isn't there.
* **refresh data**, in preview mode, reads `hudlayout.json` and `quads.json` again and loads every picture again, so changes made outside the game show up. Unsaved changes are dropped. Like the other **refresh data** buttons, it fades the screen to black and shows a "refreshing custom hud data..." overlay while it works (only the `disabletransitions` nitpick skips the fade), then a "Refreshed custom hud data" notice. The overlay is translated into every language the game has.
* The preview, in preview mode, shows the whole screen exactly as the Course Maker shows the course behind its panel, where the camera is. The game draws it the same way it draws the course itself, so everything that's on the editor's map is in it: the custom background and foreground, background tiles, tiles, coin blocks, coins, animated tiles and foreground tiles, every entity's icon and every custom enemy's preview (with its red fill), tracks, players, enemies and every other object, and the HUD.
  * The HUD sits where the game puts it, so the objects the game draws over the HUD (platforms, springs, vines and the rest) go over it in the preview too.
  * The course is drawn at full size first and then shrunk into the preview, so it's smoothed instead of losing pixels.
  * If the course can't be drawn, a red notice shows and the preview goes back to the tiles alone, with the HUD over them. If those can't be drawn either, the HUD is still drawn over the sky colour.
* The selected element blinks a red frame around itself. Clicking the preview moves the selected element there, and dragging keeps moving it. A position counted from the right or bottom stays that way.
* Dropping a `.png` onto the tab copies it into the `hud` folder. It replaces the picture of the selected element if that's an image, and otherwise becomes a new image element.
* Saving with no elements left removes `hudlayout.json`, so the default HUD comes back.
* **save text** on the other text tabs doesn't touch the custom HUD, and doesn't drop unsaved changes to it.
* Every label is translated into every language the game has.

#### 🎚️ Scrollbar Handles

Every scrollbar's handle (in the game, the menus and the Course Maker) now eases to its new size when its scroll range changes, instead of jumping. This covers the height of a vertical scrollbar's handle and the width of a horizontal one's.

* The handle eases out (`ease_out_quad`) to its new size over 0.25 seconds, restarting from where it got to if it changes again, and keeps its place along the track (a list at the bottom keeps its handle at the bottom). Its first draw shows it at its size straight away.
* For example, the custom HUD tab's scrollbar eases when an offset row is added or removed, and the suggestions' scroll bar when the list changes.

For anyone working with the GUI code: `guielement:handlesize()` gives a scrollbar's handle size as it's drawn, and how far the handle can move along its track at that size. The draw code uses it, and the real `height` (or `width`), `yrange` (or `xrange`) and `value` are never changed by it. Clicking the handle goes by its drawn shape, the same as before.

For anyone working with the HUD code (everything is in the new `customhud.lua`):

* **Loading and drawing:** `customhud_load(force)` reads the open mappack's files (`loadcustomtext()` runs it), and keeps unsaved Course Maker changes unless `force` is `true`. `customhud_draw()` draws the elements, run by `drawHUD()` after the default HUD and its extras. `customhud_replacesdefault()` and `customhud_hidesextras()` say which default parts `drawHUD()` leaves out (`hidesextras` is `true` whenever `replacesdefault` is, or with `hideextras` alone). `customhud_active()` says whether there's a custom HUD to draw now (never in the daily challenge or minigames). `customhud_update(dt)` moves image animations along, run by `game_update` and the menu next to the coin animation.
* **Values and text:** `customhud_lookup(key)` reads a variable key (a whole `<var=key>` too), `customhud_text(element)` gives an element's text, and `customhud_numbertostring(n, mindigits, maxdigits)` formats a number. `customhud_applydigits(intpart, mindigits, maxdigits)` puts the digits on the part before a decimal point, and `customhud_textdigits(s, mindigits, maxdigits)` does it to text that's a plain number. `customhud_valueisvariable(value)` says whether a value is a variable (a whole tag or a list key), and `customhud_value(element)` gives what it holds, or the value as written. In the Course Maker, `parsevalue` keeps typed values as text unless they're a whole tag, and `readfields` leaves `el.value` alone while the field still shows `valuetext(el)`, so a list key isn't rewritten by selecting it.
* **Migration:** `customhud_migratechars(element)` drops `prefix`, `suffix`, `additionalchars` and `additionalcharsatend`, and moves its tags' `prefix` and `suffix` into the text around them. `customhud_migratetype(element)` turns `"int"`, `"integer"` and `"float"` into `"number"`, and `"array"`, `"dictionary"` and `"dict"` into `"table"`. `customhud_load` runs both on every element.
* **Types:** `CUSTOMHUD_TYPES` lists the types in the Course Maker's order. `customhud_detecttype(element)` works out an auto element's type (`nil` while unrecognised), and `customhud_elementtype(element)` gives the type it's shown as. Drawing, `customhud_text` and `customhud_concats` go by it, and the Course Maker's fields by `editortype()`.
* **Errors:** `customhud_notice(text)` shows a red notice wrapped at `CUSTOMHUD_ERRORWIDTH` (40) characters, and returns whether it showed. `customhud.errors` keeps when each notice last happened, so one seen within `CUSTOMHUD_ERRORGAP` (0.5) seconds plus the last frame's length isn't shown again. `customhud_load` empties it. `customhud_error(err)` adds `custom hud error: ` in front, and `getframes` uses `customhud_notice` for its quadsize check. Every element is drawn on its own, and every `customhud_` function the game calls is wrapped the same way at the end of `customhud.lua`. A draw that errors pops what it pushed and clears the scissor.
* **Offsets:** `customhud_applyoffset(n, valueoffset)` does every number offset in turn, leaving concats out. `customhud_offsetlist(valueoffset)` gives them as `{method, amount}` (a concat is `{"concat", key, where}`), `customhud_makeoffset(list)` turns that back the shortest way, `customhud_offsetspec(offset)` gives one offset's method and amount, and `customhud_offsetunary(method)` says whether it needs no amount. `CUSTOMHUD_OFFSETS` lists the methods in the Course Maker's order.
* **Concats:** `customhud_concats(element)` says whether an element's offsets concat. `customhud_applyconcat(element, s, valueoffset)` does every concat to `s`. An image's concats go around a marker character, and `drawimageelement` draws the text either side of the picture. `drawtextline` and `textlines` draw and measure text for both kinds. `customhud_concatisliteral(key)` says whether a concat's key is a text of its own (`{text = "..."}`). In the Course Maker, `concatkey(text)` turns an entry into one and `concatentrytext(key)` turns it back (an older variable key comes back as a `<var=...>` tag).
* **Tags:** `customhud_template(element, s, digits)` fills in a text's tags, with the element's digits and rounding when `digits` is `true` (a string's own text). `customhud_animtext(element, s)` is `customhud_template(element, s, true)`. `customhud_varkey(s)` gives the key in a whole `<var=key>` (or `nil`), and `customhud_tagkey(text)` turns a tag's key text into a key. `customhud_tagcanon(tag, inner)` gives a tag as it's kept in `tags`, `customhud_tagsettings(element, canon)` its settings, and `customhud_tagsin(element)` lists an element's tags like the **edit** dropdown. `CUSTOMHUD_TAGFIELDS` lists a tag's fields, and `tagformats(set)` says whether its settings change how it's shown (a tag with only a `color` gets the element's digits). In the Course Maker, `customhud_editor.editing` is the tag being edited (`nil` for the element), and the formatting fields go through `fillformatting(t)` and `readformatting(t, textdefault)`.
* **Animation numbers:** `customhud_animnumbername(s)` gives the name in a tag (or `nil`), `customhud_animnumber(name)` its number from `animationnumbers` (or `nil`), and `customhud_animnumbernames()` lists the names for the suggestions, from `animations` and `animationnumbers`.
* **Keys:** `customhud_scankey(text)` reads `var[n1][n2]` text, giving the root, the finished parts, an unclosed bracket's text (or `nil`) and whether it's written right. `customhud_keytext(path)` turns `{"var", n1, n2}` back into text.
* **Colours:** `customhud_colour(spec)` turns a colour into `{r, g, b, a}` (or `nil`), and `customhud_colourisvariable(spec)` says whether it's a variable's. `colour(el, fallback)` and `picturecolour(el)` give an element's text and picture colours. While an element is drawn, `runcolours` holds its parts' colours and `customhud_text` marks them in the text: `COLOURON` (`\1`), the colour's index, `COLOURMID` (`\2`), the text, `COLOUROFF` (`\3`). `colourwrap(c, s)` adds them, and they nest. Outside `customhud_drawelement`, `runcolours` is `nil` and the text is plain. `textlines(s, size)` takes the marks out and gives each line as `{runs = {{text, colour}, ...}, len = characters}`, carrying the colour across lines. `drawtextline(line, lx, ly, size, base, outlined)` draws each run in its colour, only the characters that can be on screen, outlines first.
* **Colour fields:** `colourtargets(el)` lists the parts as `{id, label}` (`"element"`, `"picture"`, `"concat:<row>"` and each tag's canon). `customhud_editor.colourof` is the current one, read and written by `getcolourspec` and `setcolourspec`, and kept in step by `fillcolour(el)`, `readcolour(el)` and `updatecolour(el)`. `updatecolour` runs before `readfields`, so a concat row's colour is in `customhud_editor.concatcolours[row]` when `readoffsets` builds it. `filloffsets` fills it and `customhud_removeoffset` moves it with the rows. The GUI elements are `customhudcolourof`, `customhudcolourvar`, `customhudcolr`, `customhudcolg`, `customhudcolb`, `customhudcola` (`COLOURINPUTS`) and `customhudcolvar` (the suggestions' `"colour"` type in `accepts`).
* **Anchors:** `drawimageelement` measures the picture and its concat texts with the picture at 0, 0, places the block by the anchor, and draws the picture from its top left. Without an `anchor`, `align` sets the sideways part (`ALIGNAT`, just above `drawimageelement`) and the `quadanchor` (or the top) the rest. `drawtextelement` anchors text from what `customhud_text` gives. `textanchor(el)` gives the anchor as `{ax, ay}` (or `nil`), and `ALIGNAT` turns `align` into 0, 0.5 or 1. The `_bounds` they give are where the anchored element really is.
* **Groups:** `customhud.groups` holds the groups' settings by name, and `customhud_groupnames()` lists every name with its element count. `customhud_draw()` measures every element first (with `measuring` on, draw functions only work out `_bounds`), then draws shapes, then elements. `CUSTOMHUD_SHAPES` and `CUSTOMHUD_GROUPANCHORS` list the shapes and anchors. Groups never move elements: `elementposition(el)` is the same either way, and `drawgroups()` draws each shape around the measured `_bounds`. `groupanchor(g)` is only used by `fitheading`. `customhud_grouprect(g, l, t, r, b)` gives `{x, y, w, h}` with padding and heading, `drawgroup(name, g, rect, alpha)` draws a shape and heading, and `customhud_groupradius(g, w, h)` gives the rounded radius, kept between 0 and half of `w` and `h`. `customhud.groupbounds` holds where each shape was last drawn (unset once faded away).
* **Headings:** `groupheading(g)` gives a heading's filled-in text and width (or `nil` and `0`), and `groupheadinganchor(g)` its `headinganchor`. `fitheading(g, l, r, width)` widens a group's bounds from the side its `anchor` keeps, and `drawgroup` places the heading inside the shape, so it moves while it eases. `CUSTOMHUD_HEADINGANCHORS` lists them, and `headinganchor` is in `CUSTOMHUD_GROUPFIELDS`.
* **Easing:** `customhud_groupanimated(g)` is `true` unless `"animated": false`. It's global rather than a file local, to stay clear of LuaJIT's 200 locals. `drawgroups()` drops a group's `anim` every frame while it's off. `customhud.groupstate` holds each shape as last drawn: `key` (which elements showed, by index), `rect`, `alpha`, and `anim` (`{from, fromalpha, start}`) while easing. A new `key` starts an `anim` from the last `rect` and `alpha`. `customhud_load` empties it, so a fresh layout doesn't ease. `animated` is in `CUSTOMHUD_GROUPFIELDS`.
* **Group fields:** `customhudgroupanchor`, `customhudheadinganchor`, `customhudradius` (also in `INPUTS`, active only while **shape** is **rounded**) and `customhudgroupanimated` (run by `customhud_togglegroupanimated`) are in `GROUPFIELDS`, filled by `fillgroup` and read by `readgroup`, which writes `animated` only when it's `false`. A label row with a 6th field set (like **radius**) is greyed out while the shape isn't **rounded**.
* **Conditions:** `customhud_conditionsmet(spec)` says whether an `if` passes (`true` without rows), run by the element's `shown` check after `showif`. `customhud_conditionrows(spec)` gives `{value, op, compare, join}` rows (`join` is `nil` on the first), `customhud_testcondition(row)` tests one, `customhud_conditionop(s)` turns a written operator into its name (or `nil`) and `customhud_conditionunary(op)` says whether it has no compare. `CUSTOMHUD_CONDITIONOPS`, `CUSTOMHUD_CONDITIONSYMBOLS` and `CUSTOMHUD_CONDITIONJOINS` (`{"and", "or"}`) list them. The if row helpers live in one local table, `COND`, since `customhud.lua` was close to LuaJIT's 200 locals: put new file-level helpers in a table like it.
* **If rows:** the GUI elements are `customhudifjoin<i>`, `customhudifvalue<i>`, `customhudifop<i>`, `customhudifcompare<i>`, `customhudifx<i>`, `customhudifup<i>`, `customhudifdown<i>`, `customhudifopen<i>` and `customhudifclose<i>` (`COND.ifnames(i)`), with `customhudifand` and `customhudifor` under them. `COND.setconditionrows(n, join)` makes or removes rows, and `COND.fillconditions(el)` and `COND.readconditions()` fill and read them (with `"("` / `")"` tokens). `customhud_addcondition(join)`, `customhud_removecondition(i)` and `customhud_movecondition(i, dir)` are **+ and**/**+ or**, **x** and **↑**/**↓**. `customhud_togglegroup(i, "open"|"close"[, dir])` steps the bracket buttons (`dir` `-1` steps down, stopping at 0, and `0` clears). `customhud_conditioncompareused(i)` says whether row `i` has a compare. `COND.setparen(e, which, n)` sets a bracket's count, text (`COND.parentext(which, n)`) and width, and `COND.placeifrows()` works out every row's x positions (`ED.ifvaluex`, `ED.ifclosex`, `ED.ifxx` and the rest) from the widest brackets and sets each part's `basex`. `customhud_editor.ifrows` is the row count.
* **Offset rows:** `customhudoffsetmethod<i>`, `customhudoffset<i>` and `customhudoffsetx<i>`, with the concat kind's `customhudconcat<i>` and `customhudconcatat<i>`. A row shows one kind, and its **x** moves to its end. `customhud_editor.offsetmode` is `"number"` or `"concat"`, and `customhud_tostringavailable()` says whether **convert to string** works. `customhud_addoffset()` adds a row, `customhud_removeoffset(i)` takes one out and renumbers the rows under it so their contents stay, `customhud_moveoffset(i, dir)` moves one, and `customhud_offsetamountused(i)` says whether its amount is used. While rows glide up, `customhud_editor.slides` holds each slide: everything from its `cut` down is drawn `dy` lower, easing out.
* **Suggestions:** `customhud_editor.ac.target` is the entry they're for, and `customhud_editor.ac.cursor` where the cursor was when they were worked out. `accepts(v, vt)` says whether a type can show a value, and `offers(v, vt, depth, budget)` whether it's worth suggesting, up to `OFFERDEPTH` (3) levels and `OFFERBUDGET` (400) values. Root names are worked out once a second per type. `offers` steps over empty tables without spending budget or counting them towards the 64 entries it looks at per table, so `objects` is still searched. `templatesuggestions(text)` works out suggestions for a text of its own. Every variable suggestion has `template` set, so `applysuggestion` puts in a closed `<var=...>` tag after its `before`, and `strip` is what's taken off after the cursor. `customhud_autocompletekeypressed(key)` gets Up, Down, Tab, Enter and Escape first (from `love.keypressed`). `CUSTOMHUD_AUTOCOMPLETE_ROWS` (8) is how many show.
* **Suggestion scrolling:** they scroll by the pixel with a dropdown's wheel slide (`gui_wheelanimposition` and `gui_wheelduration` in `gui.lua`), with a GUI `scrollbar` of their own. `customhud_editor.ac.keycursor` is the one picked with the keys (`nil` while the mouse decides). `customhud_editor.ac.marquee` holds the scrolling ones by index, each with `offset`, `phase` (`"right"`, `"waitright"`, `"left"` or `"waitleft"`) and its wait, emptied whenever the list changes. Text is cut and faded by a small shader that works like `guiglass.beginround`, so it follows the list's pop and jelly. Without shaders, long suggestions are cut with a `.`.
* **Field scrolling:** `customhudscroll` scrolls the fields. `customhud_editor.pos` holds each element's unscrolled place, and what's between `viewtop` and `viewbottom` shows. Scrolled elements get `nohover` outside that part. `customhudhscroll` scrolls sideways while `customhud_editor.hscroll` is above 0: each element keeps its unscrolled x in `basex`, and `placeall` places everything every frame.
* **Element picker and name:** `elementlabels()` uses `elementname(el)` (`nil` when missing or only spaces), falling back to the `"element"` key. The name field `customhudname` is one of `INPUTS`, `FIELDS` and `ELEMENTONLY`, filled by `fillfields` and read by `readfields`.
* **Saving:** `customhud_save()` writes `hudlayout.json` with its fields in a fixed order, starting with `name`. Fields starting with `_` (like the preview's `_bounds`) are never written.
* **The tab:** `customhud_editorload()`, `customhud_editoractivate()`, `customhud_editorupdate(dt)`, `customhud_editordraw()`, `customhud_editormousepressed(x, y, button)` and `customhud_filedropped(file)` run it. The mode is `customhud_editor.previewmode` (`false` for creator mode). `customhud_togglepreview()` switches it, stops any drag, closes the suggestions, then runs `customhud_applypreviewlayout()` (which places the mode's controls, `customhudtogglepreview`, `customhudsave`, `customhudlocal`, `customhudopenfolder`, `customhudrefresh` and `customhudreplace`, and makes both scrollbars measure their handles again) and `customhud_editoractivate()`. `customhud_previewgeometry()` fits the preview (`px`, `py`, `pw`, `ph`, `ps`) into the frame: `frameleft`, `frameright`, `frametop` and `framebottom`, with the bottom bar at `barbottomy`. The column (`right`, `barx`, `viewright`, `hbarright`) always uses the full width. In preview mode, `customhud_editorupdate` only moves a dragged element, and `customhud_editoractivate` switches every field off. The mode's helpers are in the local table `MODE` (`MODE.buttonwidth`, `MODE.placeat`, `MODE.previewhint`).
* **The default HUD:** `drawmultiHUD()` in `game.lua` does nothing while `customhud_replacesdefault()` is `true`, covering the shared screen and splitscreen. So does `splitscreen_drawlives(i, view)` in `splitscreen.lua`, apart from running `splitscreenviewhud`.
* **Preview:** `drawpreviewworld(bg)` runs `game_draw()` on its own screen-sized canvas (`previewcanvas`, cleared to the sky colour `bg`), which `customhud_editordraw()` draws shrunk. While it runs, `editor_draw` is an empty function (so the panel isn't drawn into its own preview) and `graphicsalphamult` is 1. The course's own scissors stay on the canvas. It puts back `editor_draw`, the canvas, scissor, shader, stencil test and everything pushed, even on an error, then passes the error on. `previewdrawing` stops it running inside itself, and it only runs while the tab is open. If it errors, `drawpreviewmap()` draws the tiles alone (from `xscroll` and `yscroll`, with `rendercustombackground` and `map`) with `drawHUD()` over them. Both are guarded, then the preview's scissor is set again.
* **Inputs:** every field is made with `COND.input(...)`, a text input with `allowsymbols` and `bypassspecialcharacters` on, so commas and hyphens aren't swapped for the old font's `A` and `B`, and `:`, `;`, `|` and `` ` `` can be typed (`|` and `` ` `` show as a gap, since the font has no picture for them).
* `"refreshing custom hud data..."` is in `warpfadetexts` in `variables.lua`, so its overlay fades in first. New overlay texts that should fade first go there too.

#### 🔘 Title Screen Buttons

The title screen's menu items (**continue game**, **player game**, **level editor**, **select mappack**, **options** and **utils**) are now buttons, in the same places as before. They're liquid glass like every other button: they lean towards the mouse, and squash and wobble with a jelly when pressed.

* The selected item looks hovered, whether it was picked with the keys or the mouse. It replaces the arrow that used to point at it.
* **Player game**'s button shows the player count in front of its text (**1 player game**).
* The arrows that used to sit either side of the number are now **←** and **→** buttons, 2 pixels either side of **player game**'s button, liquid glass like the rest.
  * **←** takes a player away. At 1 player it opens online play, the same as Left.
  * **→** adds a player, up to 4. At 4 players it shrinks into its middle and fades out, and it grows and fades back in once there's room for another player. Both ease out (`ease_out_quad`) over 0.25 seconds (`TITLEMENU_ARROWTIME`), and a change partway through turns around from where it is instead of jumping. While it's gone, it can't be pressed. With **Reduce motion** (accessibility), it only fades.
  * Hovering either one selects **player game**, and clicking one keeps it selected.
* Left and Right (or A and D) only change the player count while **player game** is selected. Before, they changed it whichever item was selected. Left on 1 player still opens online play, also only from **player game**. Left and Right do exactly what **←** and **→** do.
* Hovering a button selects it. Pressing it runs it straight away, the same as the mappack menu's tabs, instead of when the mouse button comes up.
* Pressing a button that opens something (a title screen button, or a mappack frame in the mappack menu) squashes it and wobbles it back straight away while the screen fades out, and it's at rest once the load is done. It counts as let go when pressed, since the mouse button coming up isn't seen during a load. Once the menu has moved on, the button is put back to rest, so it doesn't wobble next time. A press that opens nothing (the new game warning, say) wobbles back as usual. Without a fade (`disabletransitions`, or **Skip trans.**), it's still at rest afterwards.
* Clicking an item now does exactly what Enter does. Before, clicking **level editor** skipped the language prompt and didn't read the animations and maps again, and clicking **options** skipped the language prompt.
* While the new game warning, the world selection popup or the language menu is open, the buttons can't be hovered.
* With the `disablemouseinmainmenu` nitpick, only the selected button looks hovered, since the mouse doesn't pick items.

For anyone working with the menu code:

* `TITLEMENU_KEYS` holds each item's text key, by its place (0 continue game to 5 utils), and `titlemenubuttons` its button. `titlemenubuttons_layout()` makes the buttons the first time and keeps their text, size and place up to date every frame, since the language and the player count can change.
* `titlemenubuttons_draw()`, `titlemenubuttons_click(x, y, button)` and `titlemenubuttons_unclick(x, y)` run the buttons. `titlemenu_shown(i)` says whether item `i` is on the menu (continue game is only there with a save to continue).
* `titlemenu_activate(i)` is what pressing item `i` does, with Enter or a click.
* `titlemenubuttons_click` and `mappackgui_mousepressed` press their buttons themselves, instead of with `button:click`, which only squashes a button after its function has run, and that's after the load. They run `guiglass.press` and `guiglass.release` first, then the button's action, then put the button's `guiglass.state` back to rest if the menu moved on.
* `titlemenuarrows` holds the player count's buttons (`left` and `right`), placed by `titlemenubuttons_layout()` and drawn, clicked and let go with the other buttons. `titlemenu_playersleft()` and `titlemenu_playersright()` are what they do, and what Left and Right do on **player game**.
* The menu no longer draws `playerselectarrowimg`, though it's still loaded with the other graphics.

#### 🌐 Better English

Better English (`betterenglish.json`) has been made again from scratch, starting from a copy of English, so every string it has now matches English's keys exactly. It reads less like English than before, in British English and with Super Mario Maker's names for things.

* Every "level" is now a "course": **save course**, **new course**, **course markers**, **course screen**, "loading course...", **stop testing course**, **skip course after ... deaths**, and the descriptions of the skip settings.
* Maps are courses too: the **courses** tab, "Course saved!", "refreshing course data..." and **reset included courses**.
* Super Mario Maker's names:
  * The level editor is the **course maker**, in the main menu, the DLC tip and the loading and returning notices.
  * Subzones are **sub-areas**, in the Mappack Creator and **continue sub-area music**.
  * The editor's palette uses **terrain** (tiles), **parts** (entities) and **gizmos** (platforming elements), and the selection hints say **part selection**.
  * The spriteset is the course's **theme**.
  * Testing a course is **test play**, **quick play** and "test playing...".
  * A starman is a **super star**, in the reduce flashing description.
* British spelling: colour (**co-op portal 1 colour:**, **background colour**, **variable colour**), centre, centred, grey, unzip and **high scores**. "config.json has no colors list" keeps `colors`, since it's the name of the key in that file.
* Words that ran together are split up: **bullet time**, **player collision**, **time limit**, **scroll factor** and **warp zone text**. The new mappack description's "withthis" is fixed.
* Many messages are worded in a more relaxed way, for example:
  * The main menu's **continue**, **choose mappack**, **choose a world**, and "starting afresh will / wipe your existing save!".
  * The reset warnings: "are you absolutely sure?", "final warning!", "really reset it all?" and "there's no going back!".
  * The pause menu's **carry on**, "exit to the menu?", "exit to the desktop?", "save? this replaces / your last save." and "progress saved!".
  * The Course Maker's "anything unsaved will be lost!", "don't forget to save / the course you're on!" and the tips in the **Custom** tabs.
  * Utils' "all done!", "mappack made!", "hang on, it's not done yet!" and "utils ran into a problem".
  * **Never skip automatically** is **never skip by itself**.
* The controls have new names, with arrows:

  | Control | English | Better English |
  |---|---|---|
  | left | left | ← left |
  | right | right | → right |
  | up | up | ↑ climb |
  | down | down | ↓ duck |
  | run | run | dash / throw |
  | jump | jump | leap / paddle |
  | reload | reload | close portals |
  | use | use | carry / use |
  | pause | pause | pause menu |
  | aimx | aimx | aim ←→ |
  | aimy | aimy | aim ↑↓ |
  | portal1 | portal1 | portal 1 |
  | portal2 | portal2 | portal 2 |

  * The binding prompts say "press a key for '...'", "push stick →" and "push stick ↓".
  * The Font Renderer's **align** dropdown has keys of its own, so it reads **left**, **centre** and **right**.
* English (`english.json`) hasn't changed, and neither has Better English's name in `names.json`.

#### 🪽 Swimwing Theme

Getting the swimwing now plays its own theme, `swimwing.ogg`.

* It plays for as long as any player has the swimwing, apart from its last second. The swimwing now lasts as long as a Super Star (`mariostarduration` in `variables.lua`, 12 seconds), instead of 10 seconds.
* Like the star theme, it hands over `mariostarrunout` seconds (1, in `variables.lua`) before the swimwing runs out: the music goes back to whatever should be playing then (see **Music Priority** below), while the swimwing itself keeps working until the end.
* Like the star, P-Switch and Mega Mushroom themes, it takes all three extra versions: `swimwing-intro.ogg` plays once before it, `swimwing-fast.ogg` plays instead of it when the time is low, and `swimwing-fastintro.ogg` (or `swimwing-introfast.ogg`) plays once before the fast version. Without a `-fast` file, the normal version keeps playing, and it doesn't get a made-up sped-up version.
* A mappack can have its own, with its own versions, in its `sounds` folder. A song's versions only come from its own folder, the same as the other themes.
* Without `swimwing.ogg` (in the game or the mappack), nothing changes: picking up the swimwing leaves the music as it is.
* Picking up another swimwing while the theme is playing doesn't start it over. Picking one up during the last `mariostarrunout` seconds, after the theme has handed over, brings it back from its intro. The same goes for the DK hammer.

#### 🔨 DK Hammer Theme

Getting the DK hammer now plays its own theme, `dkhammer.ogg`.

* It plays for as long as any player has the DK hammer, apart from its last second. The DK hammer now lasts as long as a Super Star (`mariostarduration`, 12 seconds), instead of 16 seconds.
* The same as the swimwing theme, it hands over `mariostarrunout` seconds before the DK hammer runs out, and the music goes back to whatever should be playing then. The hammer keeps swinging until the end.
* It takes `-intro`, `-fast` and `-fastintro` the same way as the swimwing theme, and a mappack can have its own in its `sounds` folder.
* Without `dkhammer.ogg`, picking up the DK hammer leaves the music as it is.
* Picking up another DK hammer while the theme is playing doesn't start it over.
* A player who dies doesn't count, for the swimwing either, so neither theme can come back during a death.

#### 🛡️ DK Hammer Invincibility

Holding the DK hammer now makes you invincible, the same way a Super Star does, for as long as you have it.

* Nothing that a star protects you from can hurt you: enemies, spikes, munchers, lava with water or spikes on it, poison water, grinders, poison mushrooms and turret shots.
* Touching an enemy kills it, the same as with a star, and it counts towards the star combo (see **Star Combo** under v1.5.0). Getting the DK hammer starts the combo over, unless you already have a star, and so does the hammer running out, unless you still have one.
* Portal turrets you carry explode, Cheep Cheeps swim away from you and icicles break on you, the same as with a star.
* Unlike a star, you don't flash through the star colours, the star theme doesn't play and dark courses don't light up. The hammer swinging over your head shows you have it.
* It lasts until the hammer is gone, `mariostarrunout` seconds after its theme has handed over, the same as a star's invincibility lasts past the star theme.
* Falling into a pit, running out of time and anything else a star doesn't protect you from still kills you.

#### ↔️ DK Hammer Direction

The DK hammer now swings the way the player's sprite faces, not the way they're moving.

* With the portal gun, the sprite faces where the gun points, so the hammer comes down on that side, even while walking the other way. Without one, it's the way the player last moved, the same as before.
* The hammer's picture, the part of it that hits enemies, and the way built-in enemies it hits are knocked all follow the same side. Before, they all went by the way the player was moving, so the hammer could come down behind a player who was walking backwards while aiming.
* For anyone working with the player code: `mario:facingdirection()` gives `"left"` or `"right"`, the way the sprite faces, worked out the same way `drawplayer` works it out (`pointingangle` with a portal gun, `animationdirection` without).

#### 💥 DK Hammer Sound

Every enemy killed with the DK hammer now plays `dkhammerhit.ogg`, on top of the usual sound of the enemy being killed.

* It's a sound like any other: a mappack can replace it in its `sounds` folder, the Course Maker's custom sounds list it, and animations can play and stop it by name (`dkhammerhit`).

#### 👀 Bumper Blinking

Bumpers now blink by themselves every now and then, not only after a player bounces off them.

* After its eyes open, a bumper waits a random 1 to 5 seconds (`bumperblinkmin` and `bumperblinkmax` at the top of `enemies/grinder.lua`), then shuts its eyes for 0.15 seconds (`bumperblinklength`), so it never blinks straight after opening its eyes. That's 3 seconds on average, about 20 blinks a minute, like a person. Before, it waited 2 to 6 seconds.
* Every bumper picks its own wait, and a new one after every blink, so neighbours don't blink in step. A blink by itself doesn't wiggle the bumper: only bouncing off it does.
* Bouncing off a bumper mid-blink starts the usual wiggle and blink straight away, and its random wait starts again once its eyes open.
* For anyone working with the enemy code: `grinder.idleblinkwait` is the time left before a bumper blinks by itself, and `grinder.idleblink` is the time its eyes have left shut while it does (`false` with its eyes open). The bounce's `blinktimer` works the same as before, and a blink by itself doesn't change what a bounce does.

#### 🌐 New Languages

The game has six new languages: **French** (Français), **German** (Deutsch), **Italian** (Italiano), **Finnish** (Suomi), **Polish** (Polski) and **Dutch** (Nederlands). Pick them in the language menu, the same as the others.

* Each one has every string English has: the menus, the Course Maker, the pause menu, accessibility and its descriptions, the custom HUD tab, Utils and the loading overlays, including the new "saving map..." overlay.
* They're written in lower case like English, and only the strings English writes in capitals use them.
* Labels are kept short so they fit where the English ones do. Lines of text split over several lines are no wider than the English lines, apart from a few characters.
* The game's font has no ż, so Polish writes it as z ("może" shows as "moze"). Every other letter these languages use is in the font.
* The new files are `french.json`, `german.json`, `italian.json`, `finnish.json`, `polish.json` and `dutch.json` in `languages`, and `names.json` has their names.
* The "Refreshed ... data" notices, "Could not save map!" and other notices that are in English in every language stay in English in these too.

#### 🎶 Music Priority

The music priority (see the Initial Release and v1.4.0) has two new themes, and music changers are part of it now. From the top:

1. Mega Mushroom
2. Starman
3. DK Hammer
4. Swimwing
5. P-Switch
6. Music changers, while one is on
7. The course's music

* Only the highest one that's going plays. Once it's over, the next one down takes over, so a swimwing picked up during a star plays its theme once the star runs out, if it hasn't run out first.
* A theme that's taken over by one above it starts again from its intro when it comes back.
* Without its song, a theme is skipped, so the next one down plays instead.
* **Music changers:** a music changer that's switched on no longer cuts off a powerup or P-Switch theme. It waits, and its song starts once every theme above it is over. Switching it off while a theme is playing leaves the theme alone. Before, switching a music changer on stopped whatever theme was playing, and the theme didn't come back until something else checked the music.
* When every theme is over, the music changer that's on plays its song again, or the course's music if none is on. This also goes for the end of the low time sound: before, the course's music came back even while a music changer was on.
* A theme starting stops a music changer's song too. Before, the star, P-Switch and Mega Mushroom themes played on top of it.
* The in-game tip about the music priority lists the new order.

### ✨ Improvements

#### 🌐 Separate Language Keys

A few words in the language files were used in more than one place, with a different meaning in each. Changing one changed all of them: setting `"custom"` to `"data"` renamed the Course Maker's **Custom** tab, but also the **custom** button in its **Tiles** tab. Each of those places now has a key of its own, so a language can word them differently.

| New key | What it's for | The key it used to share | What still uses that key |
|---|---|---|---|
| `editor customtab tiles` | The **tiles** page in the Course Maker's **Custom** tab | `tiles` | The **Tiles** tab |
| `editor tilestab custom` | The **custom** button in the Course Maker's **Tiles** tab | `custom` | The **Custom** tab |
| `editor animations save` | **save** in the **Animations** tab | `save` | **save** at the bottom of the Course Maker, which saves the course |
| `editor tools portal gun` | The **Tools** tab's **portal gun** tool, and its name at the bottom of the screen while it's picked | `portal gun` | The course's **portal gun** setting in the **Main** tab |
| `reset warning reset` | **reset** in the **Reset All Settings** warning | `reset` | **reset** in the **Custom** tab, which resets a custom image |
| `a11ycat physics` | The accessibility **physics:** category | `physics:` | The mappack's **physics:** setting |
| `a11ycat camera` | The accessibility **camera:** category | `camera:` | The mappack's **camera:** setting |
| `a11ycat controls` | The accessibility **controls:** category | `controls:` | **controls:** in the pause menu and the controls popup |
| `a11y hud outline` | The accessibility **hud outline** setting | `hud outline` | The mappack's **hud outline**, in the **Custom** tab's **hud** text |

* Every language file has the new keys, worded like the key they used to share, so nothing changes until a language rewords one. An older language file without a new key uses its own wording of the old key (not English).
* Words that mean the same everywhere still share a key: **open folder**, **refresh data**, **back**, **yes**, **no**, **cancel** and the rest. Esperanto has no wording for **reset**, so the **Reset All Settings** warning shows it in English there, as before.

#### ⏸️ Pause Menu Layout

Both columns of the pause menu (everything but the buttons at the bottom) now sit in the middle of the room the buttons leave them, with their middles level. Before, both stayed at the top of the pause box, leaving a big gap with only **accessibility** under them and barely any room with **respawn at previous death** and **start over** stacked. The right column also started higher, since it's taller.

* The room runs from the top of the pause box to the top of the highest button under the columns: the bottom row (**accessibility** and **skip course**), then **respawn at previous death** and **start over** when they're on offer.
* Each column is centred in that room on its own, so their middles match to the nearest pixel. With only the bottom row, the left column moves down about 6 pixels and the right about 22. With both stacked buttons, the left moves up about 11 and the right down about 5.
* Neither column goes within 4 pixels of the top of the box (`PAUSEMENU_TOPGAP` in `game.lua`). If the taller one would, the shared middle moves down until it fits.
* Everything in a column moves together (options, their **>**, sliders, dropdowns and the checkbox). The buttons and the accessibility page stay put.
* A greyed out button still counts. Only whether it's on offer matters, so the columns don't move while the menu slides to the accessibility page and back.
* For anyone working with the pause menu code:
  * `pausemenu_offsety()` is gone. `pausemenu_boxoffsety()` is what it used to be, and the accessibility page goes by it alone. `pausemenu_leftoffsety()` and `pausemenu_rightoffsety()` add each column's shift. In `game.lua`, put positions through `lefty(y)` and `righty(y)` (replacing `pausey(y)`), so new rows move with their column.
  * `pausemenu_columnshifts()` gives both shifts, centring each column between the box top and `pausemenu_buttonstop()` in `accessibility.lua` (the highest button on offer; one not made yet counts as one line tall). The left column runs from its first option to `pausemenu_leftbottom`, the right from `PAUSERIGHT.controls.labely` to `PAUSERIGHT.bottom`.
  * The left column's layout is `PAUSELEFT` (`y`, `gap` and `linegap`). `pausemenu_optiony(i)` gives option `i`'s y, and `pausemenu_optionlines(i)` its lines (the label, with **stop testing course**, **restart** or **suspend** in place of **save game** as before, and its second line). Drawing and measuring both use them.

#### 🧊 No Liquid Glass

A nitpick made liquid glass opaque. **Generate Nitpicks File** added it to an existing file.

* Every glass panel (buttons, checkboxes, dropdowns, text inputs, sliders, scrollbars, right-click menus, popup boxes like the pause menu, notices and the Course Maker's background) becomes a solid pane with the same rounded corners.
* Nothing is blurred, behind a panel or behind the pause menu, and the frame is never drawn to a canvas for the glass to read, as with flat glass quality. The shine (lit rim, curve highlight, top sheen, inner glow) and the soft shadow are gone.
* A pane is fully opaque black, or its own colour, fully opaque: the red **save** button stays red, the open mappack menu tab white, and the colour swatches keep their colours.
* In place of the rim, each pane has a flat outline a game pixel wide, in the rim's colour and strength, so a black button still shows on a black pane. **Increase contrast** strengthens it. Highlights and dividers on a panel keep their own see-through colour, without an outline.
* Everything still moves the same (lean, hover growth, squash and jelly, pop-ins), **Reduce motion** works as before, and hovering still goes by the shape as drawn.
* It also worked from a mappack's own `nitpicks.json` while that mappack was open.
* **Reduce transparency** (accessibility) later became the saved setting for this effect. It no longer starts from a nitpick or gets overridden by a mappack's `nitpicks.json`. **Reset All Settings** turns it off.
* Toggling **Reduce transparency** or **Increase contrast** now eases the change with `ease_out_quad` over 0.25 seconds (`guiglass.fadetime` in `guiglass.lua`), in real time, so also while paused.
  * Reduce transparency fades the glass out as the opaque pane fades in (and back), with the pause menu's blur. The glass only stops reading what's behind it once the pane is fully in.
  * Increase contrast eases everything together: tint and opacity, rim colour and strength, highlights and the brighter grey text.
  * Toggling again partway eases back from where it got to. The first draw shows the glass as it is.

#### 🔍 Selected Buttons Grow

The title screen's buttons (**continue game**, **player game**, **level editor**, **select mappack**, **options** and **utils**) and the mappack frames in the mappack menu's **local**, **dlc** and **minigames** lists now grow when they're selected with the keys or a controller, the same as when the mouse is on them.

* It grows by the same amount (1.03 times) and eases the same way, without leaning (unless the mouse is on it too). The last selection shrinks back as the new one grows.
* With **Reduce motion** (accessibility), nothing grows, the same as with the mouse.
* For anyone working with the GUI code: a button with `forcehoverscale` set grows while `forcehover` is on (and `nohover` is off), through `forcescale` in `guiglass.push`'s options, which grows an element to its `hoverscale` without the lean towards the mouse. `titlemenubuttons_layout()` sets it on the title screen's buttons, and `mappackgui_frame` on every mappack frame. Set it on any other button picked with the keys to make it grow too.

#### 🟢 Luigi's Suits

* Raccoon Luigi's and Tanooki Luigi's tails now match Mario's. Before, Luigi had a longer, straight tail in brown and orange stripes. Now every frame has Mario's shorter, curled tail, with the same red fill, orange stripes and brown outline, in the same pose for each frame. It's coloured the same way as Mario's too, so it takes the first colourable's colour.
  * The tail is placed against Luigi's own body, which is taller than Mario's, so it still joins up with his back in every frame.
  * Frames where Mario's tail can't be seen (standing facing forwards, for example) don't show Luigi's either.
* Tanooki Luigi's whole suit now matches Tanooki Mario's, in every frame and every gun pose. Before, Luigi's suit had no brown in it, orange hands and shoes, a plain front and his old striped tail.
  * The hood has Mario's shape, ears and outline around the face, and Luigi's eyes and moustache stay brown, the same as Mario's.
  * The body has Mario's brown lines down the front and orange belly, the shoes stay brown, and the tail is the same as Mario's.
  * Each part of Luigi is matched to the same part of Mario, row by row, so the suit fits his height. His arms, legs and body keep their raccoon shape: only the hood can grow past his outline, as it does on Mario.
* Raccoon, Tanooki and Cape Luigi's arms while running at full speed now match Mario's. Before, Luigi held his arms lower, by his chest, with his hands further out. Now they're spread out at his shoulders, the same as Mario's, in every gun pose.
* Raccoon and Tanooki Luigi's arms while flying now match Mario's too. In those frames, everything under Luigi's collar (his arms, body, legs and tail) now matches Mario's, so the arms and tail sit the same way they do on Mario. His head is still his own.
* Cape Luigi's flying frames already matched Mario's, so they haven't changed.
* Raccoon, Tanooki and Cape Luigi now aim the portal gun during the spin attack, the same way Mario does. Before, Luigi's spin attack frames looked the same in every gun pose. Now, in the front, side and back frames, he holds the gun up, up and out, straight out or down, with his hand and sleeve in the same places as Mario's. The rest of Luigi's body in those frames hasn't changed.
* Of Luigi's sprites, only `raccoonanimations.png`, `tanookianimations.png` and `capeanimations.png` in `alesans_entities/characters/luigi` changed. Their sizes and frame layout are the same as before, so Luigi's `config.json` doesn't need any changes.
* Fixed Tanooki Luigi's fire sprite.

### 🐛 Bug Fixes

* Changing a word in a language file now only changes it where it means that thing (see also **Separate Language Keys** above). Before, setting `"custom"` to `"data"` also renamed any custom enemy category called `custom` in the **Tiles** tab.
  * Custom enemy categories (enemy folders, or `editorcategory`) are shown exactly as named, never translated.
  * New keys: the **Tiles** tab's built-in categories (`"entity category level markers"`, `"entity category platforming elements"`, `"entity category items"`, `"entity category enemies"`, `"entity category i/o objects"`, `"entity category gates"`, `"entity category portal elements"` and `"entity category custom enemies"`; the **Custom** tab's **enemies** keeps `"enemies"`), the Font Renderer's `"align left"`, `"align center"` and `"align right"` (it used the controls' `"left"` and `"right"`), the Mappack Creator's tabs (`"mappack creator general"`, `"mappack creator worlds"`, `"mappack creator hud"`, `"mappack creator text"`, `"mappack creator course"` and `"mappack creator create"`), its `"ending colour:"` (the skins tab keeps `"colour:"`), its camera (`"camera default"`, `"camera centered"`, `"camera forward only"`) and portal gun options (`"portal gun normal"`, `"portal gun none"`, `"portal gun 1 only"`, `"portal gun 2 only"`, `"portal gun gel"`), its `"no subzones"`, and Jumping Juggle Jamboree's `"wind none"`. Colour names stay shared. A minigame's dropdown entries are only translated through their own keys, so a Rival Rumble Royale song called `custom.ogg` shows its own name.
  * Every language file has the new keys, worded like the key used before. Keys nothing uses any more are gone: `"level markers"`, `"platforming elements"`, `"items"`, `"i/o objects"`, `"gates"`, `"portal elements"`, `"custom enemies"`, `"general"`, `"worlds"`, `"course"`, `"create"`, `"center"`, `"centered"`, `"forward only"`, `"default"`, `"normal"`, `"none"`, `"1 only"`, `"2 only"` and `"gel"`. Places that show the same thing still share a key. An older language file without the new keys shows them in English.
  * For anyone working with the text code: in `main.lua`, each built-in entry of `entitiesform` has a `textkey`, and the **Tiles** tab draws `TEXT[form.textkey]`, or the category's name without one. In `utilsmenu.lua`, `mpdropdown`'s `translate` can be a prefix that makes each option's key (`"camera "`), `ui.mptabname(name)` gives a Mappack Creator tab's name and `ui.FR_ALIGNKEYS` holds the align keys. In `minigames.lua`, a dropdown option's `display` lists its entries' keys. Give a new place its own key whenever the word could mean something else elsewhere.
* With **Continue subzone music** on, going into a subzone while the Mega Mushroom theme was playing no longer leaves the subzone silent. The theme stopped, since the Mega Mushroom doesn't carry over, but the course's music didn't start. The same goes for the new swimwing and DK hammer themes.
* Saving a big map in the Course Maker no longer closes the game. Before, it could stop responding for a long time, then close without an error, and the map wasn't saved.
  * Each tile's text used to be added to the end of one long string, copying everything so far every time: megabytes, tens of thousands of times on a big map. Now the tiles go in a list that's joined once at the end. The file written is exactly the same.
  * A map with 20,000 tiles or more (`savemapoverlaytiles` in `variables.lua`) saves in the background (see **Background Loading** under v1.4.0), with the screen faded to black and a "saving map..." overlay ("saving course..." in Better English, translated into every language), so the window keeps responding. Smaller maps save straight away, as before.
  * Everything that saves the map waits for it: **save level**, Ctrl+S, testing a course, going through a pipe into a sub-area or warp zone in the Course Maker, and saving before going to the menu or another map.
  * If there still isn't enough memory, a red "Could not save map!" notice shows, and the existing map file stays as it was.
  * For anyone working with the editor code: `savemap` builds the map's text in the table `parts` and joins it with `table.concat` in a `pcall`. It runs `overlayyield()` on every tile, which does nothing unless the overlay is showing.
* The mappack menu now lists the same mappacks as Mari0 AE. Before, mappacks in the `mappacks` folder could go missing from the **local** tab.
  * `options.txt` only has `modmappacks` in it when the mappack folder (misc. tab) is `alesans_entities/mappacks`, and Mari0 AE reads a file without it as `mappacks`. Legendary Edition stayed on `alesans_entities/mappacks` unless `modmappacks` was there, so the `mappacks` folder was never looked at. This happened whenever Mari0 AE had saved `options.txt` with `mappacks` picked, and every restart after picking `mappacks` yourself.
  * Now a file without `modmappacks` means `mappacks`, as in Mari0 AE. The selected mappack stays selected, and its saves are read from `saves` again. A first start, with no `options.txt`, still uses `alesans_entities/mappacks`.
  * For anyone working with the settings code: `loadconfig` sets `mappackfolder` to `"mappacks"` and `savesfolder` to `"saves"` as soon as it has a file, and `modmappacks` changes them to the `alesans_entities` ones. `saveconfig` writes `modmappacks` before `mappack`, so the folder is right when the mappack is checked. `defaultconfig` still sets `alesans_entities/mappacks`, which only stays without a file.
* Hitting a block with an item in it no longer crashes the game (`mushroom.lua:133: attempt to compare number with nil`) when there's no `nitpicks.json`. Without the file, the nitpicks are never read, so the time an item takes to come out of a block (0.7 seconds, or 0.4 with `mariomakerblockphysics`) was never set. Mushrooms, flowers, stars, Yoshi eggs and everything else that comes out of a block used it.
  * Items now take 0.7 seconds to come out, the same as with `mariomakerblockphysics` off in a `nitpicks.json`. Nothing changes with the nitpick on.
  * For anyone working with the nitpicks code: `mushroomtime` now starts as `classicmushroomtime` in `variables.lua`, and `loadnitpicks` still switches it to `mmmushroomtime` with the nitpick on. `loadnitpicks` returns before setting anything when there's no global or local `nitpicks.json` at startup, so any nitpick that sets a value other than `true` or `false` needs a starting value of its own.
* Spin attacking with the cape while wearing any hat but the standard one (hat 1) no longer draws the hat facing the wrong way. On the spin frame where the player turns to face the other way, only the standard hat was turned with them, so every other hat kept facing the way the player was walking, back to front on their head. Now every hat turns with the player on that frame.
  * For anyone working with the player drawing code: in `game.lua`, the spin check that flips `dirscale` (`v.spinanimationtimer < raccoonspintime and v.spinframez == 2`) now runs after the `currenthat == 1` branch, for every hat. `raccoonhatspinoffsetX` is still only for the standard hat, the only one drawn in raccoon form.
* Fixed an issue with Glados's "Well, you found me. Congratulations. Was it worth it?" sound looping constantly.
* With `mariomakerblockphysics`, a block with many coins can be hit again while it's still bouncing, as long as it has coins left. The hit starts its bounce over from the beginning, so its scale goes back to normal size and it grows again, and another coin pops out of it with the coin sound, the same as any other hit. Before, every hit while it bounced was ignored, so hitting it quickly (from below in a tight space, say) lost coins.
  * This goes for ? blocks and bricks with many coins.
  * Once it gives out its last coin (it's on its way to becoming a used block), hits are ignored again until its bounce is over, so it can't give a coin it doesn't have.
  * Every other block works the same as before: a ? block or brick with an item, a coin or nothing in it ignores hits until its bounce is over.
  * Without the nitpick, nothing changes.
  * For anyone working with the block code: the check at the top of `hitblock` in `mario.lua` lets a hit through on a bouncing block when its entity is `manycoins` and its bounce has no `pendingtile` (the used block it turns into). `createblockbounce` then replaces the bounce with a new one, which is what starts the scale over.
* **Respawn where you died** (accessibility) and **respawn at previous death** now keep the spot where you land on the ground. Before, no spot was ever kept, because the game thought every one of them was inside a solid tile. The check expected "nothing there" to come back as `nil`, but it comes back as `false`, so every spot looked like it was inside a wall and was thrown away. You came back at the start or a checkpoint instead.
  * A spot where you really are inside a solid tile still isn't kept, the same as before. Semisolid tiles still don't count.
  * For anyone working with the accessibility code: `checkintile` gives back what a hitbox is in, or `false` (never `nil`) when it isn't in anything. `insidesolidtile(p)` in `accessibility.lua` now goes by whether it found something, instead of comparing it with `nil`.
* Shift now gives `"` on `'`, `<` on `,`, `>` on `.`, `|` on `\` and `~` on `` ` ``, in every text input. Shift+4 now gives `$` instead of `^`, and Shift+6 gives `^`.

### For anyone working with the music code

* `music.special` has `swimwing` and `dkhammer`, with `-fast`, `-intro` and `-fastintro`. Unlike `pbutton` and `megamushroom`, they don't set a `<name>sound`, since they aren't sounds.
* `music:loadspecial(name, file)` now does nothing when `file` isn't there, apart from taking away the last folder's versions. Before, a missing file crashed.
* `swimwingactive()` and `dkhammeractive()` say whether a theme should be playing: a living player has the swimwing or DK hammer with more than `mariostarrunout` seconds of it left, and its song is loaded. Both are `false` in Rival Rumble Royale with **None** picked as the battle music, the same as `starmusicactive()`.
* `prioritythemes` (local to `game.lua`) lists the themes in order, each with its name and the function that says whether it's going. `topprioritytheme()` gives the name of the one that should be playing, or `nil`. Add a theme to the list to give it a place in the priority.
* `updatemusicpriority()` goes through `prioritythemes`: it stops every theme but the top one, then plays the top one with `playprioritytrack`. With none going, it plays the music changer that's on (`playmusictrack`), or the course's music (`playmusic`), when a theme was just stopped or nothing is playing.
* `activemusicchanger()` gives the music changer that's switched on, or `nil`.
* `stopmusic()` also stops the swimwing and DK hammer themes, and the song of every music changer that's on. The music changer stays on.
* `musicchanger:play()` switches the music changer on, but only plays its song while `topprioritytheme()` is `nil`. `musicchanger:stop()` only plays the course's music then too.
* The P-Switch checks `topprioritytheme()` when it's pressed, so every theme above it keeps playing.
* The swimwing and DK hammer run `updatemusicpriority()` when they're picked up (in `smbsitem:action`), when they reach their last `mariostarrunout` seconds and when they run out (both in `mario:update`), unless the course is finished. `mario.swimwing` and `mario.dkhammer` count down from `mariostarduration`.

### For anyone working with the player code

* `hasstarpower(p)` says whether player `p` is invincible the way a star makes them: `p.starred`, or `p.dkhammer` is still counting down. Every check that used to look at `starred` for invincibility or star kills now uses it: the star logic in `mario:floorcollide`, `mario:rightcollide`, `mario:leftcollide` and `mario:ceilcollide`, the spike, muncher, lava and clear pipe checks, `mario:turretshot`, `mario:addstarcombo`, and `turret.lua`, `cheepcheep.lua`, `poisonmush.lua`, `icicle.lua`, `grinder.lua` and `risingwater.lua`. It's a global function, so enemy files can use it without a player method.
* Checks that are about the star itself still use `starred`: its colours, the star theme, the reduce flashing glow, bunny ear colours and lighting up dark courses.

### For anyone working with the language code

* `TEXT_SPLITKEYS` (in `languages.lua`) lists every split key with the key it used to share, like `["editor tilestab custom"] = "custom"`. `set_language` gives a split key the language's wording of the old key when the language's file doesn't have the split key.
* Give a word its own key when a new place uses it with a different meaning, and add it to `TEXT_SPLITKEYS` with the key it would otherwise share, so older language files keep their wording. Reuse a key only when it means the same thing in both places.

## v1.5.0

### 🧩 New Features

#### ⭐ Star Combo

Enemies killed with a Super Star now give a combo, like stomping enemies without landing does, instead of each enemy's own score.

* The first enemy gives 100 points, then 200, 400, 500, 800, 1000, 2000, 4000, 5000 and 8000. Every enemy after that gives a 1up. The scores are `starcombo` in `variables.lua`.
* The combo starts over at 100 whenever you get a star, including a new one while you still have one, and whenever you lose it: when it runs out, or when a Mega Mushroom wears off.
* Bowser still gives no points for a star kill, and doesn't move the combo on.
* This also covers a Mega Mushroom, since it gives you a star. Kills as huge Mario or as a Tanooki statue without a star still give the enemy's own score.
* Minigames keep the enemy's own score.
* `mario:addstarcombo(points)` gives the next score of the star combo, or `points` when the kill isn't from a star. `mario:combooneup()` is the 1up both combos give once they run past their last score.

#### 🕹️ Konami Code: Every Mappack

* Typing the Konami code in a mappack whose worlds are all unlocked already now unlocks every world in every mappack, in both mappack folders, along with the cheats. A notice says "All worlds in all mappacks unlocked!".
* This is kept for good: `unlockallworldspersistently` is added to `options.txt`, and every time the game starts, every world of every mappack is unlocked again. Mappacks added since, and DLC downloaded since, are unlocked too, as soon as they're opened.
* Only worlds that actually exist (with an `N-1.txt` course) are unlocked, the same as the Konami code in one mappack.
* The first time in a mappack, the Konami code still only unlocks that mappack's worlds, like before.
* The `unlockallworldspersistently` nitpick does the same without the Konami code: with it set to `true` in `nitpicks.json`, the game adds `unlockallworldspersistently` to `options.txt` when it starts. It only works in the global `nitpicks.json`, since it's only read at startup. **Generate Nitpicks File** adds it to an existing file.
* **Reset All Settings** takes it out of `options.txt` again, along with every unlocked world. With the nitpick on, it comes back the next time the game starts.
* For anyone working with the settings code: `unlockmappackworlds(folder, name)` unlocks every world of one mappack, `unlockallmappackworlds()` does it for every mappack, and `unlockallworlds_setpersistent()` does that and turns `unlockallworldspersistently` on. Each of the first two returns how many worlds were newly unlocked.

#### ⏪ Respawn at Previous Death

The game now keeps track of every death in the course you're playing, and the pause menu can take you back to them.

* Every death is kept: every player's, in every area of the course, whether **Respawn where you died** (accessibility) is on or not. Each one is where that player last stood on solid ground before dying, the same spot respawn where you died uses.
* A spot where the player is inside a solid tile (or a block that acts like one) is never kept, so you can't be sent back into a wall. The last spot where they weren't stays instead. Semisolid tiles don't count: a spot inside one of those is kept as usual.
* Deaths aren't kept in the Course Maker, while testing a course from it, in minigames or in the daily challenge. A death without solid ground to go back to (one in an area before you landed in it) isn't kept either.
* They're forgotten when the course ends, on a game over, when the course is skipped and when you go back to the menu. Starting another course starts a new list.

While **Respawn where you died** is on, the pause menu has a **respawn at previous death** button.

* It sits just above **skip course**, or above **accessibility** when **skip course** isn't on offer (see **Start Over** below for how the buttons stack).
* The first press takes you back to your last death. If you've just come back at a death (by dying, or with the button), it takes you to the death before that one instead. Press it again to keep going further back.
* Dying again adds the new death to the end of the list and brings you back there, so the next press goes to the death before it.
* It's greyed out, and can't be pressed, while there's no earlier death to go back to: before the first death, and once you're back at the first one. It's also greyed out once the course is finished, while everyone is dead and while the screen is fading.
* Pressing it closes the pause menu, and as soon as it has finished closing, every player dies, with their respawn set to that previous death. The music stays off while it closes.
* It's a death like any other: you lose a life (a game over if it was your last), you lose your form, and **skip course** counts it. The course then starts again in the area of that death, with the players where they stood before it. You come back blinking invincible, the same as with respawn where you died (see **Respawn Invincibility** below).
* The death it causes isn't added to the list, so the next press goes to the death before the one you came back at.
* Opening the pause menu again before it has finished closing calls it off, and the music comes back when the menu closes. If the course ends while the menu is closing, nothing happens and the music comes back.
* It isn't shown in the Course Maker, while testing a course from it, in minigames, in the daily challenge or online.
* With the keyboard, Up and Down move through it with the other stacked buttons (see **Start Over** below). Enter presses it.
* It's kept clear of the left column's text beside it and inside the pause box, in every language. Its label is translated into every language the game has.
* For anyone working with the accessibility code: `accessibilitydeaths` holds the deaths, oldest first, each one `{x, y, course, sub, index}`, and `accessibilityrespawncursor` is the index of the death the players last came back at. `accessibility_respawnprevious()` is what the button runs: it closes the pause menu and sets `accessibilityrespawnpreviouspending` to the death's index. `accessibility_startoverupdate()` then kills every player with `die("killscript")` once the menu has finished closing, with `accessibilityrespawningprevious` set to the death while it does, so `accessibility_playerdied` sets the respawn to it instead of keeping a new death. `accessibility_canrespawnprevious()` says whether it can be pressed and `accessibility_respawnpreviousshown()` whether it's shown. `accessibility_resetdeaths()` forgets every death.
* `pausemenu_respawnshown()` says whether the button is on the pause menu.

#### 🛡️ Respawn Invincibility

Coming back where you died no longer clears any enemies around you. You come back invincible instead.

* Every player who comes back with **Respawn where you died** (or **respawn at previous death**) spawns in the blinking invincibility animation, the same one you get after a hit. It starts at `actualinvincibletime`, so it lasts as long as that blink normally does.
* While that spawn blink lasts, you're also immune to everything that kills outright, not just to normal hits: custom enemies, lasers, laser fields, lava, poison, turret shots and so on.
* Falling into a pit, running out of time and animation scripts that kill the player still work as usual, since they aren't objects.
* The immunity ends as soon as the spawn blink does. Anything else that takes over the player during it (a grow animation from a power-up, a pipe and so on) ends it early. The normal blinking after a hit never gives this immunity.
* A player who comes back already in an animation (a vine start, for example) doesn't get the spawn blink.
* `respawnenemyclearradius` is gone from `variables.lua`, along with the code that kept enemies away from where you came back.
* For anyone working with the player code: `mario.respawninvincible` is `true` while the spawn blink is going. `mario:die(how)` does nothing while it's on, unless `how` is `"pit"`, `"time"`, `"script"` or `"killscript"`. `mario:update` clears it once the player's animation is no longer `"invincible"`.

#### 🔁 Start Over

The pause menu has a **start over** button, which starts the course again.

* Pressing it closes the pause menu, and as soon as it has finished closing, every player dies. The music stays off while it closes.
* It's a death like any other: you lose a life (a game over if it was your last), you lose your form, and **skip course** counts it. The course then starts again from its start, the same as after any death.
* Once you've reached a checkpoint in the course (a checkpoint entity or a checkpoint flag), it says **start over from checkpoint** instead, and the course starts again from that checkpoint, in its area.
* **Respawn where you died** doesn't apply to it, so you never come back where you paused. It isn't kept as a death for **respawn at previous death** either, and that button goes back to the latest death again afterwards.
* Opening the pause menu again before it has finished closing calls it off, and the music comes back when the menu closes. If the course ends while the menu is closing, nothing happens and the music comes back.
* It's greyed out, and can't be pressed, once the course is finished, while everyone is dead and while the screen is fading.
* It isn't shown in the Course Maker, while testing a course from it (that has **stop testing level**), in minigames and the daily challenge (they have **restart**), or online.
* Its label is translated into every language the game has, in both versions.

**A taller pause box**

* The pause box now takes 87.5% of the screen's height instead of 75% (`PAUSEMENU_HEIGHTFRACTION` in `game.lua`, with `PAUSEMENU_WIDTHFRACTION` for its width, still 75%), and it's centred up and down: 14 pixels from the top and bottom of the screen, instead of 28 from the top. Everything in it moves up with it, so it all stays in the same place inside the box.
* **accessibility** (or **back**) and **skip course** sit at the bottom of the box, 4 pixels above its bottom edge, side by side in the middle. The accessibility page is taller, so it shows more settings at once.
* Above them there's now room for two buttons stacked on top of each other: **respawn at previous death** just above the bottom row, then **start over** above that. When **respawn at previous death** isn't shown, **start over** moves down to be just above the bottom row.
* Every one of these buttons is in the middle of the pause box, in every language. A stacked button would only move right if its label were too long to fit in the middle without running into the left column's text beside it.
* With the keyboard, Down from **shader2** goes to the top of the stack. Down goes down through the stack and then to the bottom row: back to the button you came up from, or **skip course** if you came down into the stack from **shader2**. Up from either button of the bottom row goes up into the stack, and Up from the top of the stack goes back to **shader2**. Left and Right still move between **accessibility** and **skip course**. Buttons that are greyed out are skipped.

For anyone working with the pause menu code:

* `pausemenu_boxtop()` and `pausemenu_boxbottom()` give the pause box's top and bottom edges in game pixels. Everything in the pause menu is still laid out for a box that starts an eighth of the way down (`PAUSERIGHT`, the left column, the accessibility page's `viewporttop`), and `pausemenu_offsety()` is how far it all moves to stay in the centred box. Add it to any new position in the pause menu.
* The pause menu's buttons are `PAUSEBUTTON_A11Y`, `PAUSEBUTTON_SKIP`, `PAUSEBUTTON_RESPAWN` and `PAUSEBUTTON_STARTOVER` in `pausemenubuttoncol`. `pausemenu_buttonenter()` runs when the keyboard comes down onto the buttons, and `pausemenu_buttonvertical(dir)` moves up and down through the stack.
* `accessibility_startover()` is what **start over** runs: it closes the pause menu and sets `accessibilitystartoverpending`. `accessibility_startoverupdate()` runs every frame in `game_update`, and kills every player with `die("killscript")` once the menu has finished closing, with `accessibilitystartingover` on while it does, so `accessibility_playerdied` leaves those deaths out. `accessibility_canstartover()` says whether it can be pressed, `accessibility_startovershown()` and `pausemenu_startovershown()` whether it's shown, and `accessibility_startoverfromcheckpoint()` whether it goes back to a checkpoint.

#### 📖 Accessibility Descriptions

Every accessibility setting now has a description that says what it does.

* It pops up once the same setting has been hovered with the mouse, or selected with the keyboard, for more than 1 second (`DESC_DELAY` in `accessibility.lua`). Whichever of the two you used last decides which setting it's about.
* It's a glass box that pops in from its middle over 0.2 seconds (`DESC_TIME`), and pops back out as soon as you move to another setting, a gap between settings or the **back** button. The next setting's description then pops in after its own second. With **Reduce motion**, it fades instead.
* It doesn't show while one of the page's dropdowns is open, while the tabs or the pause menu's pages slide, or while a popup is over the menu.
* **Options menu:** it sits right of the options box, with its middle halfway down the screen, where the controls tab's **F6** note goes.
* **Pause menu:** on the accessibility page, the top of the pause box moves 40 pixels down (`PAUSEMENU_DESCPAN`) as the page slides in, and back up as it slides out. Its bottom stays where it is, so **back** stays in the same place. The description sits above the box, as wide as it, in the middle of the room that makes. Settings and the scrollbar move down with the box, and the page shows a little less at once.
* Every description is translated into every language the game has. Each one fits in 4 lines above the pause box.
* For anyone working with the accessibility code: a description is the `TEXT` key `"a11ydesc <setting>"`, like `"a11ydesc reducemotion"`. `accessibility_optionsdrawdescription()` and `accessibility_pausedrawdescription()` draw them, and `pausemenu_descpan()` says how far the top of the pause box has moved down.

### ✨ Improvements

#### ⏸️ Pause Menu

* The game stays paused until the pause menu has finished closing. Before, everything started moving again as soon as you closed it, while it was still shrinking away. Animations, animated tiles and screen shake wait for it too.
* The music waits for it too: it comes back once the pause menu has finished closing, instead of as soon as you pick **resume** or press the pause key. After **start over**, it doesn't come back at all, since everyone dies as soon as the menu has closed.
* The pause menu only takes input once it has finished opening. Nothing works while it opens or closes: no keys, controller buttons or clicks, including Enter and the pause key. Before, Enter and the pause key worked while it was still opening. Keys pressed while it opens or closes don't reach the game either.
* The same goes for its prompts (**quit to menu?**, **quit to desktop?**, **save game?** and **save highscore?**): each one only takes input once it has finished opening, and not while it closes.
* Everything behind the pause menu is now blurred, with the same blur as the glass, before the dark layer goes over it. The blur fades in and out with the menu. It isn't there with **Reduce transparency** (accessibility) or in flat glass quality, the same as the glass itself.
* For anyone working with the pause menu code: `pausemenu_isopen()` says whether the pause menu counts as open (open, or still closing), and `pausemenu_takesinput()` whether it takes input (open and done opening). `pausemenuopen` itself still only says whether it's open or opening. `guiglass.blurbehind(alpha)` blurs everything drawn so far on the screen, and glass drawn after it reads the blurred picture.

#### ♿ Accessibility Spacing

* The accessibility settings, in both the options menu and the pause menu, now have 3 pixels of space between each setting, so the pages don't look as cramped. The gap between a category's last setting and the next category's name went from 3 to 6 pixels, so the categories still stand apart.
* For anyone working with the accessibility code: the gaps are `ITEM_GAP` and `CATEGORY_GAP` at the top of the layout part of `accessibility.lua`.

* With `modernsizechangeanimation`, a player with a Starman who changes size keeps flashing in the star's colours like before, but the colour they're on stays the same until the animation is over. The blinking keeps time, so it carries on from the same colour afterwards instead of jumping ahead. This works with `dontfreezeonsizechange` too. For anyone working with the player code: `mario:modernsizeplaying()` says whether a modern size change animation is playing on the player.

* At the end of a castle, Toad's or the princess's first line now shows as soon as you reach them, instead of 3.2 seconds after you start walking. Every line after it keeps the same gap after the first one as before, and so does pressing a button to finish the game.
  * If you never reach Toad (stuck behind something, for example), his lines don't show, but the time left still goes into the score once the castle end sound is over and `aftercastleendtime` has passed, and the next course loads, the same as before.
  * If you never reach the princess, her lines start once the castle end sound is over, so the ending always goes on.

* **Pit rescue** (accessibility) now bounces you back up out of the pit instead of putting you back on the last solid ground you stood on.
  * It happens as soon as the bottom of your hitbox reaches the bottom of the level, instead of once you've fallen all the way out of it.
  * You bounce as high as your highest jump: the jump you'd get with a full-speed run-up while holding jump. It uses your character's `jumpforce` and `jumpforceadd` (or the portal physics ones in mappacks with portal physics), so it goes as high as that character can jump, whatever speed you were going.
  * You always get the full bounce, whether or not you're holding jump. Letting go of jump while you're still going up changes nothing: the bounce doesn't slow down and you don't switch back to normal gravity, so it always reaches its full height. Once you start falling, letting go of jump works as usual again.
  * It no longer counts as a hit: you keep your form, along with your shoe, helmet or Yoshi, and you don't blink. Before, a powered-up player dropped one size and a small player blinked.
  * It doesn't catch you while you're underwater (an underwater course, water tiles or rising water), in quicksand, or while your controls are turned off (in a cutscene, for example). Falling out of the level then is a death, as usual.
  * It only catches you once: falling into a pit again before you land on something is a death, as usual. Bouncing off an enemy, a spring, a note block or a faith plate lets it catch you again, the same as landing. That new bounce isn't the pit bounce, so letting go of jump works on it as usual.
  * For anyone working with the accessibility code: `accessibility_pitholdsjump(p)` says whether letting go of jump should be ignored right now (the pit bounce is still going up). The jump release handlers skip `mario:stopjump()` while it's `true`. It replaces `accessibility_pitjumpcut(p)`, which is gone.
* Bunny ears stay on their idle frame while you're crouched on the ground.
* Wagging your tail as Raccoon or Tanooki Mario while riding Yoshi keeps Yoshi in his jumping pose, instead of switching him to his standing pose. This goes for his tongue pose too.

#### 🛠️ Course Maker

* Map previews on the **Maps** tab's buttons now have rounded corners, running alongside the button's own corners, the same as mappack icons.
* The right-click menus for entities, built-in enemies and custom enemies (`rightclickmenu`, with or without `rightclickmenudisplay`), and the track's **track grabs:** menu, now draw their title and options in the middle of their rows, like the **Maps** tab's right-click menu.
* For anyone working with the GUI code: a button with `roundimage` set to `true` cuts its `image` to rounded corners that run alongside the button's (`guiglass.insetradius`, with the image's offset as the inset).

#### 🐛 Wiggler

* Wigglers now resist fire: fireballs bounce off the head and every piece of the body with the block hit sound, the same as dry Goombas.
* A new death animation. When a Wiggler dies (a Starman, a shell, a hammer and so on), its head jumps straight up, without moving sideways, at `wigglerdeathjumpforce` (10, in `variables.lua`), then falls with the usual gravity for killed enemies (`shotgravity`).
  * Its body follows the head the way it does while it walks: every piece follows the exact path the head takes, 10/16 of a tile behind the piece in front, so the body slides in behind the head, goes up after it and comes back down after it.
  * Hitting any piece of the body kills the whole Wiggler this way. Before, every piece flew off on its own.
  * If the head falls out of the course first, the rest of the body carries on falling by itself at the speed it had.
  * For anyone working with the enemy code: `goomba:wigglerstarttrail()` starts the path from where the body is, and `goomba:wigglerupdatetrail(dt)` adds where the head is to it and moves the body along it.
* With `mariomakerblockphysics`, a ? block (or a brick with something in it) now only turns into a used block once its bounce is over: after it has grown and shrunk back to its normal size, the same moment the item comes out. Before, it turned into a used block as soon as it was hit, so it grew and shrank already used.
  * While any block bounces, hitting it again is ignored completely, without even the bump sound, until its bounce is over. This goes for blocks that can be hit again and again too, like bricks, so a used block-to-be can't give a second item either. (Since v1.8.0, a block with many coins left is the exception: see v1.8.0's bug fixes.)
  * Hidden blocks still show straight away when they're hit, and broken bricks still break straight away. Note blocks don't change, like before.
  * Without the nitpick, blocks change as soon as they're hit, like before.
* The mappack menu's tabs (**local**, **dlc**, **daily challenge** and **minigames**) are now buttons, in the same places and the same sizes as before. They're liquid glass like every other button, lean towards the mouse, and squash and wobble with a jelly when clicked. The open tab is a white pane with black text and a lit rim, like the old selected tab. Clicking a tab still slides to its page, and Left and Right (or A and D) still switch tabs. Clicking the tab that's already open does nothing.
* For anyone working with the menu code: `MAPPACKTABS` holds each tab's text, position and width, `mappacktab_select(i)` opens tab `i` (0 to 3), and `mappacktabbuttons_draw()`, `mappacktabbuttons_click(x, y, button)` and `mappacktabbuttons_unclick(x, y)` run the buttons.
* The mouse wheel now scrolls the mappack menu's **local**, **dlc** and **minigames** lists the way a web page scrolls, the same as the Course Maker's lists and long dropdowns. Before, it moved the selection up and down like the arrow keys.
  * Every notch moves the list 100 screen pixels (`DROPDOWN_WHEEL_PIXELS`), or less with a fine scrolling wheel or a touchpad. The list slides there on an ease-in-out curve that takes up to 0.2 seconds, and a notch that comes in mid-slide moves the target further and carries on at the speed the list already has.
  * The list stops at its top and bottom, and the scrollbar follows it.
  * While the list slides, the frame under the mouse becomes the selected one, like hovering on a web page. With the mouse off the list, the selection stays on a frame in full view. In the minigames list, only a minigame in full view follows the mouse, since picking one scrolls it into full view.
  * Dragging the scrollbar, or moving with the keyboard, takes over from the wheel straight away.
  * The minigames' description and highscores still scroll with the wheel when the mouse is over them, and an open dropdown there still keeps the wheel. The daily challenge page has no list, so the wheel still works like Up and Down there.
  * For anyone working with the menu code: `mappackgui_wheel(button)` scrolls the open page's list, and `gui_wheelduration(distance)` is how long a wheel slide over `distance` game pixels takes.
* The world selection popup no longer draws worlds the mappack doesn't have (with no `N-1.txt` course) in black. Their spot is left empty, so the other worlds stay where they were. Worlds that exist but haven't been reached are still drawn in dark grey.

#### 🛹 Inertia Physics

With `inertiaphysics` (or **Inertia physics** in accessibility), conveyor belts, red seesaws and parabeetles now pass on their speed too, like every other moving object.

* **Conveyor belts:** Jumping or walking off a belt keeps its speed, so you fly off the way it was going, faster on fast belts. A belt that's switched off, or one pushing you against a wall, counts as standing still, so switching a belt off under you doesn't fling you anywhere. A belt flipped with **reverse** passes on its new direction straight away.
* **Red seesaws:** Jumping or falling off a red seesaw keeps the speed of the spot you stood on. The further out from its middle you stand, the faster that spot moves as it tilts, so jumping off the end of a seesaw that's swinging up launches you higher, and off one that's swinging down gives you less. A red seesaw on a track passes on the track's speed as well. Standing on one while a tile holds you still counts as standing still.
* **Parabeetles:** Jumping or falling off a parabeetle keeps its speed, so you fly off the way it was flying, faster off a green one. Since it rises while you stand on it, jumping off one that's going up jumps higher, and falling off it carries you up with it for a moment. A parabeetle on a track passes on the track's speed instead, like before.
* Getting on works the same as for other moving objects: landing on a belt or red seesaw with speed from another moving object makes your speed relative to the new one.
* For anyone working with the object code: `belt:update`, `redseesaw:update` and `parabeetle:update` call `inertiacarry` for every player they carry. `belt:inertiaidle()` keeps the players on a switched-off belt counted as carried, at a speed of 0.

#### 🪓 Axe Cutscene

The axe cutscene (see **Axe Cutscene** under v1.4.0) now only grabs custom enemies that can kill the player. A custom enemy counts when any of `kills`, `killsontop`, `killsonbottom`, `killsonsides`, `killsonleft`, `killsonright` or `killsonpassive` is on at the moment the axe is grabbed.

* Those are deleted when they're off screen, stopped, turned to face the player, animated and made to fall, the same as before.
* A custom enemy with its `enemy` parameter on (`"enemy": true` in its `.json`) is never grabbed, even if it can kill the player.
* Every other custom enemy (a platform, a decoration, a coin, an enemy that runs the mappack's logic...) is left alone, the same way as ones with `resistseverything` or `resistsenemykill`. It isn't deleted off screen and isn't stopped, turned or dropped. Like everything else, it still stands still during the freeze and while the bridge breaks, then carries on from where it stopped.
* Built-in enemies are grabbed the same as before.
* For anyone working with the player code: `axegrabs(kind, v)` in `mario.lua` says whether the cutscene grabs an enemy: never a custom enemy with `enemy` on, otherwise one with any of the settings in `AXE_KILLFIELDS` on. `mario:axedeleteoffscreenenemies()` and `mario:axeholdenemies()` both use it.

#### 🧱 Corner Clipping and Hitting Rows

**Corner clipping**

* Bonking a block with your head while only just reaching under its side slides you past its corner, the same as before. How far is now `cornerclipdist` in `variables.lua` (0.25 of a tile), measured from the block's side to your hitbox's side. Before, it was 6/16 of a tile, worked out for a player exactly 12/16 wide.
  * Reaching 0.25 or less into the block slides you past it. Reaching 0.4 into it bonks it.
  * It works the same from both sides: your right side into the block's left side, and the block's right side into your left side.
  * It only happens when there's nothing solid beside the block on that side, like before. It now works out where to put you from your own width, so characters of any width slide right up to the block's side.
  * This covers tiles, button blocks and frozen coins.
* A minigame's `cornerslide(x, y, player)` now runs when you slide past a tile's corner on either side. Before, it only ran on the left.

**Corner clipping on objects**

* Objects that act like blocks now slide you past their corners too, the same way tiles do: POW blocks, conveyor belts, snake blocks, springs (big and small), ON/OFF switch buttons, clear pipes, and flip blocks with all their variants (action blocks, ON/OFF switch blocks, propeller boxes and cannon boxes).
  * Reaching `cornerclipdist` (0.25 of a tile) or less into one of their sides slides you past it, from either side, as long as nothing solid is beside it on that side and there's room for you there.
  * Tiles, blocks and these objects count as solid beside it. Enemies and items don't.
  * You slide past before the object reacts, so a POW block doesn't go off, a flip block doesn't flip, an ON/OFF switch doesn't switch and there's no bump sound.
  * Wide objects (belts and big ON/OFF switch buttons) work from their outer sides, however wide they are.
  * It doesn't happen while Huge or Mega, with your gravity turned by gel, inside a clear pipe, or on an object you're carrying. A belt with purple gel on its bottom still catches you, and a tiny player whose middle is under a clear pipe can still go into it.
* For anyone working with the player code: `mario:cornerclipspan(left, right, solidleft, solidright, ignoreplatforms)` is the corner clip for anything that covers `left` to `right`. `mario:cornerclip(x, ...)` now runs it for column `x`. `mario:objectcornerclip(a, b)` is the object version: `vercollision` in `physics.lua` runs it before a player moving up touches an object, and skips the collision when it returns `true`. The objects it covers are `CORNERCLIP_GROUPS` in `mario.lua`, and what counts as solid beside them is `CORNERCLIP_SOLIDS`.

**Hitting a row**

* Hitting your head on a row of blocks can now hit two at once. The block under your centre is hit, and so is the one beside it if its side is `multihitdist` (0.25 of a tile, in `variables.lua`) or closer to your centre.
  * With two blocks side by side, standing right under the line between them, or up to 0.25 to either side of it, hits both. Any further from it, and only the one you're under is hit.
  * The second block reacts the same way as the first: items, coins, bricks breaking, coins on top being collected, and spikes and lava on its bottom.
* The same goes for a row of enemies and blocks that aren't tiles: built-in enemies, custom enemies, flip blocks, button blocks and frozen coins. Every one of them in the same row (with the same bottom) whose side is within `multihitdist` of your centre gets hit too, the same as if you'd bonked it on its own.
* Coins and collectables work the same way sideways: the column under your centre counts, and so does the one beside it if its side is within `multihitdist` of your centre.
* Huge and Mega players work the same as before.
* For anyone working with the player code: `mario:ceilcollide(a, b)` now runs `mario:ceilcollideobject(a, b)` (what `ceilcollide` used to be), then `mario:ceilmultihit(a, b)` for the rest of a row. `mario:cornerclip(x, solidleft, solidright, ignoreplatforms)` slides the player past a block's corner, and returns which way, or `nil` if they bonk it.

#### 🎨 New Looks

These now use graphics based on Mario Multiverse's:

* Goombrat
* ON/OFF buttons
* Super Leaf
* Hammer Suit
* Frog Suit
* Blue Shell
* Boomerang Flower
* Boomerang (the projectile)
* Fire Bros.
* Ice Bros.

#### 🎮 Player Control Helpers

The keyboard and controller handlers in `game.lua` (`game_keypressed`, `game_keyreleased`, `game_joystickpressed` and `game_joystickreleased`) no longer repeat the same block for every control. They go through a few shared helpers instead.

* Every control works the same as before: jump, run, reload, use, left, right, up and down still press and let go the same way, and only the first control a key or button is bound to does anything.
* Controller presses now check the controls in the same order as everything else: run, reload, use, left, right, up, down. Before, they checked up and down before right. This only matters with one button bound to more than one of them, and it means pressing and letting go of that button now go to the same control.
* Portal 1 and Portal 2 still work the way they did, outside the helpers.

For anyone working with the input code:

* `player_keypressed(i, bind, key)` presses player `i`'s control `bind` if `key` is bound to it. It returns whether the key matched the binding, and whether the press went through.
* `player_keyreleased(i, bind, key)` lets go of it, and returns whether the key matched the binding.
* `player_joystickpressed(i, bind, joystick, button, enabled)` and `player_joystickreleased(i, bind, joystick, button, enabled)` do the same for a controller button. With `enabled` set to `false`, a matching button counts as a match but does nothing. Leaving it out counts as `true`.
* `PLAYERBINDS` is the list of controls checked after jump, in order. `PLAYERPRESSACTIONS` holds what each control does to the player when it's pressed (jump wags and jumps, run fires, reload takes the portals away, and so on). Change an entry there to change what a control does on both the keyboard and a controller.
* Letting go of jump still ends the jump, except in minigames that keep jump held and during the pit rescue bounce.

#### 🎨 New Looks

These have new sprites:

* Goombrat
* ON/OFF switch buttons
* Super Leaf
* Hammer Suit
* Frog Suit
* Blue Shell
* Boomerang Flower
* Boomerang projectile
* Fire Bros.
* Ice Bros.

### 🐛 Bug Fixes

* **Respawn where you died** (accessibility) now works in sublevels. Before, dying in a sublevel put you at the sublevel's start (or wherever the game starts players when it has no spawn) instead of the last solid ground you stood on. Coming back into a sublevel after a death, the game checked the spot against the sublevel number before it was set, so the spot always looked like it was in another area and was thrown away.
* Coming back where you died (or with **respawn at previous death**) where the camera had reached a boundary (the edge of the map or the axe, usually) no longer draws some tiles in the wrong place. The tiles were built for one spot, but the camera ended up on another one the game thought they'd already been built for, so most tiles were drawn shifted while coin blocks and foreground tiles stayed in place.
  * The tiles are now built again whenever the camera lands on another tile column or row than the one they were last built for, whatever moved it there.
  * The camera now stops at the axe when it loads, like it does while you play. Before, it could load past the axe and get pulled back on the first frame.
  * With **Smooth camera** (accessibility), loading a course now always starts the smoothing over. It used to only start over when the camera loaded somewhere other than where it was last shown. A camera against the edge of the map or the axe loads in exactly that spot again, so the camera from before you died was put back.
  * A camera that would load inside a camera stopper is pushed out of it, to the side you're on. Before, it stayed inside, since stoppers only stop a camera moving into them.
  * For anyone working with the camera code: `updatespritebatch()` now sets `spritebatchX[1]` and `spritebatchY[1]` to where it built the tiles. `camerasnap` clears `camerasmoothingstate["shared"]`. `camerastop:snapout(cx, cy, vw, vh, px, py)` moves a camera out of a stopper, towards the player at `px`, `py`, and `camerasnap` runs it for every stopper.
* **Respawn where you died** no longer drops you straight back into the enemy that killed you. See **Respawn Invincibility** below. Enemies around the checkpoint itself are no longer cleared when you don't come back there.
  * For anyone working with the accessibility code: `accessibility_takerespawn(level)` now takes the level `startlevel` is loading (`"1-2"`, or `"1-2_3"` for a sublevel) and only gives back the respawn point when it's in that course and area.
* With `inertiaphysics` and **Jump buffer** (accessibility) both on, jumping the moment you land on a moving object no longer doubles its speed. Before, the buffered jump happened before the object could carry you, so landing counted as landing on something stationary and the game forgot your speed already had the last object's speed in it. The next time the object carried you, its speed was added on top again. Now a landing only counts as a fresh start when you're still on the ground afterwards.
* With `inertiaphysics`, moving objects now pass on their speed while you're blinking invincible: after a hit, after coming back where you died, and when testing a course from a position in the Course Maker. Before, the blinking counted as a cutscene, the same as a pipe, so jumping or falling off a moving object kept none of its speed until the blinking was over.
* Custom enemies with `platform` now carry you properly while they fall, for example a tracked one that runs off the end of its track. Before, they only caught a player whose feet were within 0.1 of a tile of their top. A platform falling fast moved further than that in a frame, so you kept dropping onto it, stopping and dropping again, and bounced on it instead of riding it down. Now, while it's moving down, it also catches you as far away as it moved that frame, the same as a platform on a track does.
* Custom enemies with `trackplatform` now keep carrying you after they fall off the end of their track. Before, only the track carried you, so as soon as the enemy left it, nothing did: you landed on it, stopped, dropped back onto it as it fell away, and bounced on it the whole way down. Now it carries you the same way its track did (with `trackplatformchecktable` and `trackplatformpush`) for as long as it's still moving up or down. Once it stops, it's only a platform if it has `platform` too, like before.
  * For anyone working with the enemy code: `trackcontroller:release` sets `trackreleased` on the object it lets go of.
* Testing a course from the Course Maker with the editor panel open no longer leaves the panel's buttons, dropdowns and text inputs clickable while you play. Closing the panel switches them off once its closing animation is over, but that animation only finishes while the Course Maker is drawing, so it never did once the test started. Now testing switches them off straight away.
  * For anyone working with the editor code: `editorclose(instant)` closes the panel without its animation when `instant` is `true`, and switches its GUI off straight away.
* Nothing can carry a player while they're on the flagpole any more: holding on while the others catch up, sliding down, or waiting at the bottom before walking off. Before, a moving object they were touching could still move them, so they could be pulled off the pole or dragged along it. This covers tracks, custom enemies with `platform`, red seesaws, donut blocks, ice blocks, icicles, Shy Guys, parabeetles and rising lava floating a Dry Bones shell. Platforms, conveyor belts, Big Moles, snake blocks and seesaw platforms already left them alone, and now check it the same way.
* Nothing carries a dead player any more. Before, in multiplayer, a player who died while standing on something that carries players (a parabeetle, for example) kept being carried by it during their death animation and while waiting to respawn. Every object above now leaves a dead player alone, so their death animation plays where they died.
  * For anyone working with the object code: `carryignored(w)` in `physics.lua` says whether an object that carries or pushes things has to leave `w` alone: a dead player, or one on the flagpole. Every carrier checks it. It only counts players (the ones in `objects["player"]`), so fireballs and other things with a `playernumber` are carried as usual. `mario:flagsliding()` says whether the player is on the flagpole (the flag animation, until it gives them their physics back).
* Grabbing the axe while swimming now keeps the swim animation playing while you hang still during the freeze and while the bridge breaks. Before, you stayed stuck on whichever swim frame you were on.
* Falling during the walk to Toad or the princess after the axe now plays the falling animation, or the swim falling animation in water, and lands back in the running pose. Before, the walk skipped it, so you kept your running pose in the air.
  * For anyone working with the player code: `mario:axeswimhang(dt)` runs the swim animation for the axe player while they're held still, if they're in water and in the air.
* With `modernsizechangeanimation`, a player with a Starman now keeps flashing through the star colours while they power up or down, the same as with the classic animations. Before, every part of the animation put the player's normal colours back, so the flashing stopped until it was over. This also covers `dontfreezeonsizechange`. Once the star runs out, the player's own colours (the new ones, or the old ones on the parts that show the old look) come back. Mega Mario and **Reduce flashing** aren't affected.
* Coins and collectables now have the same height as a regular tile when it comes to collecting them. A player only collects one when their hitbox actually reaches into its tile.
  * Ducking under a coin or collectable no longer collects it. Before, a big player who ducked still collected whatever was in the tile above their head, since the game always checked one tile above the middle of their hitbox.
  * A big player in mid-air no longer collects a coin or collectable in the tile above them that their hitbox doesn't reach, and always collects one in every tile their hitbox does reach. Before, the game only checked a few fixed points, so it could do either.
  * Just touching the edge of the tile doesn't count. The hitbox has to reach `coinoverlapepsilon` tiles into it (0.0001, in `variables.lua`).
  * This covers small, big and every other size. Huge and Mega players, and coins hit from below a block, work the same as before.
* **Coyote time** (accessibility) now jumps as Raccoon, Tanooki, Bunny or Cape Mario. Before, pressing jump just after walking off a ledge wagged your tail (or floated with your ears) instead. The jump bind wags before it jumps, and while coyote time lasts you're still falling, so the wag started a float that held you at a slow fall and ate the jump.
  * A press that coyote time turns into a jump no longer wags, or plays the tail swing sound.
  * A coyote jump also clears any float or cape flight left over from the air, so it's always a full jump from the ground.
  * Pressing jump once coyote time is over wags like before.
  * For anyone working with the player code: `mario:wag()` does nothing while `accessibility_coyote(self)` is `true`, and `mario:jump()` clears `float`, `floattimer`, `ignoregravity` and `capefly` when it uses coyote time.
* **Hold to fire** and **Rapid hold execution** (accessibility) now keep throwing while you carry something, like a cube. Before, they stopped as soon as you picked anything up, or even stood next to something you could pick up, though pressing run yourself still threw.
  * Carrying something with the use button (a cube, for example) no longer stops the repeats. You keep holding it while you throw.
  * Carrying something with the run button (a shell or an enemy) still stops them, since a run press drops it.
  * Standing next to something that a run press would pick up still stops them too, so they don't keep picking it up and dropping it. Something that can't be picked up with run doesn't stop them.
  * For anyone working with the accessibility code: `canautofire(p)` no longer checks `p.pickup` and `p.pickupready` on their own. It only stops on a carried object with `rigidgrab`, or when `runwouldgrab(p)` is `true`. `runwouldgrab(p)` says whether a run press right now would pick up `p.pickupready`, with the same checks as the pick up part of `mario:fire`.

## v1.4.0

### 🧩 New Features

#### 🎵 Music

The star theme, the princess theme, the P-Switch theme and the Mega Mushroom theme can now have their own intros and fast versions, the same way course music can.

* `starmusic`, `pbutton` and `megamushroom` take all three extra versions:
  * `-intro` plays once before the song.
  * `-fast` plays instead of the song when the time is low.
  * `-fastintro` (or `-introfast`) plays once before the fast version.
* `princessmusic` takes `-intro`.
* Put them next to the song they belong to: in `sounds` in the game, or in a mappack's `sounds` folder. For example, `pbutton-intro.ogg` goes next to `pbutton.ogg`.
* A song's versions only come from its own folder. A mappack's `pbutton.ogg` doesn't pick up the game's `pbutton-intro.ogg`, and switching to a mappack without an intro doesn't keep the last mappack's one.
* When the time runs low, the P-Switch and Mega Mushroom themes switch to their `-fast` versions, the same way the star theme does. Without a `-fast` file, the normal version keeps playing. Unlike the star theme, they don't get a made-up sped-up version.
* A mappack's star theme without `starmusic-fast.ogg` is still sped up for low time. If the mappack has `starmusic-fastintro.ogg`, that plays first instead of a sped-up copy of `starmusic-intro.ogg`.
* In Rival Rumble Royale, a music pack's star theme can have its own fast intro too (`star-fastintro.ogg` or `star-introfast.ogg` next to `star.ogg`). The mappack's star theme, with all its versions, comes back when the battle ends.
* `pbuttonsound` and `megamushroomsound` still work in the Course Maker's custom sounds and in animations. They play the main song, without its intro.

#### 🧱 Music Functions

For anyone working with the music code:

* `music.special` lists the songs that load their versions from their own folder, and which versions each one takes.
* `music:loadspecial(name, file)` loads one of those songs and the versions next to it, and takes away any versions that folder doesn't have.
* `music:stoptrack(name)` stops a song, its fast version and both their intros.
* `music:trackplaying(name)` checks whether any of those four is playing. `music:isplayingwithintro(name)` only checks one version and its intro.
* `playprioritytrack(name)` plays the star, P-Switch or Mega Mushroom theme: the fast version when the time is low, with its intro first. It does nothing if the right version is already playing.

#### 👾 Refresh Data

A new **refresh data** button in the Course Maker's custom enemies tab (**Custom → Enemies**), bottom left, where the other tabs have **update image** and **update sounds**.

* It loads every custom enemy again, so changes to their `.json` and image files show up without leaving the editor.
* The entity list and the enemy dropdown update with it. The selected enemy stays selected if it's still there.
* A notice says "Refreshed enemy data" when it's done.
* The button is translated into every language the game has.

#### ⚙️ Automatic Enemy Reload

A new nitpick, `automaticenemyreload`. With it on, the Course Maker loads every custom enemy again each time a map is loaded or tested, the way it did before v1.4.0. Changes to enemy files then show up on the next map load, without pressing **refresh data**. Maps load slower with it on, the more custom enemies a mappack has. **Generate Nitpicks File** adds it to an existing file.

#### 🖼️ Background Refresh Data

The custom backgrounds tab (**Custom → Backgrounds**) has a **refresh data** button too, under the animated backgrounds text.

* In the Course Maker, and while testing a map from it, background and foreground pictures are now only decoded once. Loading another map that uses the same picture reuses it instead of decoding it again.
* **refresh data** decodes them all again, so changes to a picture show up without leaving the editor. It also picks up pictures added to the `backgrounds` folder since, and shows a "Refreshed background data" notice.
* New picture files are still found on every map load. Only changes to a picture that's already been loaded need **refresh data**.
* Outside the Course Maker, nothing is kept: backgrounds load the same way as before. The kept pictures are let go when you leave the editor or open another mappack.

#### ⚙️ Automatic Background Reload

A new nitpick, `automaticbackgroundreload`. With it on, the Course Maker decodes backgrounds and foregrounds again on every map load, the way it did before v1.4.0, so you never need **refresh data** for them. **Generate Nitpicks File** adds it to an existing file.

#### 🗺️ Map Refresh Data

The Course Maker now reads the mappack's maps once, when you open it from the menu, instead of every time a map loads or the editor panel opens.

* Opening the Course Maker from the menu reads which maps exist and decodes their previews (the pictures in the mappack's `editor` folder). Loading a map, testing one and opening the editor panel all use what was read then.
* Saving a map in the Course Maker only changes that map's entry, and its preview if it gets a new one. Pasting or deleting a map from the maps tab's right-click menu does the same. Nothing else is read again.
* The **Maps** tab has a **refresh data** button, right under **save level**. It reads again every map and preview that was changed outside the game since: edited, added or deleted. Only those are read again, and only changed previews are decoded again.
* A map added outside the game shows up after **refresh data**, with new worlds, levels and sublevels added for it if it needs them. Worlds and levels are never taken away.
* Pressing it fades the screen to black and shows a "refreshing map data..." overlay ("refreshing course data..." in Better English) while it reads, then fades back in. The fade plays even with the mappack's **Skip trans.** setting on, the same as selecting a map in the Course Maker. Only the `disabletransitions` nitpick skips it.
* A notice says "Refreshed map data" when it's done.
* **refresh data** doesn't reload the map you have open. Load it again from the **Maps** tab to see changes made to it outside the game.
* With `noeditorpreviews` on, the previews aren't decoded at all, since they aren't shown.

#### ⚙️ Automatic Map Reload

A new nitpick, `automaticmapreload`. With it on, the Course Maker reads every map and decodes every preview again each time a map is loaded or tested, or the editor panel is opened, whether anything changed or not. Changes made outside the game then show up without pressing **refresh data**. Maps load slower with it on, the more maps and previews a mappack has. **Generate Nitpicks File** adds it to an existing file.

#### 🎞️ Animation Cache

Mappack animations are now read and decoded once, instead of on every map load. This also speeds up going into subzones in normal play.

* The first map load lists the mappack's `animations` folder (and its subfolders) and decodes every animation file. Every load after that builds the animations from what was kept, without touching the disk. Character animations (`alesans_entities/characters/<name>/animations`) are kept the same way.
* Every load still makes its own animations from what was kept, so nothing that happens to an animation during a course carries over to the next load.
* Creating, saving, renaming or deleting an animation in the Course Maker updates the cache for that file only. Saving an animation without renaming it doesn't even list the folder again.
* What's kept belongs to one mappack. Loading another mappack, or opening the Course Maker from the menu, starts it over.

The **Animations** tab has a new button between **save** and **x**, showing the counterclockwise arrow from `graphics/GUI/directions.png` (the same icon as the boo circle's right-click menu).

* Pressing it lets go of every kept animation and reads them all again, so changes made to animation files outside the game show up. The animation you had open stays open if it's still there.
* Changes to the open animation that weren't saved are dropped, so its file's own contents show.
* Hovering over it for a second shows a tooltip under it: "Press this button to reset animations cache". The tooltip is a liquid glass box that pops in with a jelly, like a dropdown list, and pops back out with one when the mouse leaves the button.
* The tooltip is translated into every language the game has. Its lines are split so it fits under the button.
* A notice says "Reset animations cache" when it's done.

#### ⚙️ Automatic Animation Reload

A new nitpick, `automaticanimationreload`. With it on, the animation cache is reset every time a map is loaded or tested in the Course Maker, so every animation is read and decoded again, the way it was before v1.4.0. Changes made to animation files outside the game then show up on the next map load, without pressing the arrow button. Normal play still uses the cache. Maps load slower with it on, the more animations a mappack has. **Generate Nitpicks File** adds it to an existing file.

#### 🧩 Map Parse Cache

Loading a map now splits up its tiles and turns them into numbers once, then keeps the result.

* Loading the same map again builds it from what was kept, without reading or parsing the file again.
* Every load still checks the file's size and modtime, and the tile counts the map was parsed with. A map that was saved, changed outside the game, or parsed before the tiles changed is parsed again.
* The check for custom enemies that don't exist still runs on every load, against the enemies loaded at the time. It now looks names up in a set instead of going through the whole enemy list for every tile.
* **update image** in the Course Maker's tiles tab (**Custom → Tiles**) lets go of every parsed map, since the checks for tiles that don't exist depend on the tileset. Loading another mappack, or opening the Course Maker from the menu, does too.
* This works in normal play as well as in the Course Maker.

#### 📢 Update Overlays

Every button in the Course Maker's **Custom** tab that loads something again now fades the screen to black and shows an overlay first, the same way **refresh data** in the **Maps** tab does:

* **update image** in the graphics tab: "updating graphics..."
* **update image** in the tiles tab: "updating tiles..."
* **update image** in the backgrounds tab: "updating backgrounds..."
* **update sounds** in the sounds tab: "updating sounds..."
* **refresh data** in the enemies tab: "refreshing enemy data..."
* **refresh data** in the backgrounds tab: "refreshing background data..."
* The **Animations** tab's reset button: "resetting animations cache..."

Dropping a new tileset onto the window shows "updating tiles..." too, since it runs **update image**. Each overlay is translated into every language the game has, and so is "refreshing map data..." now. Only the `disabletransitions` nitpick skips the fade.

#### 🧱 Animation and Map Parse Functions

* `animationcache_get(path)` returns an animation file's decoded contents, reading it only the first time. `animation:init` uses it, and `animation:decode` now also takes an already decoded table.
* `animationcache_changed(path, samefiles)` forgets one file, and the lists of files too unless `samefiles` is `true` (only its contents changed). The editor runs it whenever it writes or removes an animation.
* `clearanimationcache()` lets go of every kept animation. `resetanimationcache()` is what the **Animations** tab's arrow button runs.
* `clearmapparsecache()` lets go of every parsed map. `savemap` forgets the map it saves.
* `drawanimationcachetooltip()` draws the arrow button's tooltip.

#### ⏳ Background Loading

Everything that shows a loading overlay (loading a level, the Course Maker, a mappack or save data, testing a level, returning to the menu or editor, saving, and every **update** and **refresh data** button) now does its work in the background instead of stopping the whole program until it's done. The new `overlaytask.lua` handles it.

* The game is frozen while the work runs: nothing updates, keys are kept for later (see **Keys Pressed While Loading** below) and any other input is ignored. The window isn't: it keeps drawing frames and handling its own events, so it can be moved or closed and never stops responding.
* The work runs a piece at a time, about 33 milliseconds a frame (`OVERLAYTASK_BUDGET`), so the window still gets about 30 frames a second. Vsync is turned off while it runs and turned back on when it's done: with vsync on, every frame waited for the monitor, and a frame whose work ran past a refresh waited for a whole extra one, which made loading take about twice as long. The fade before it keeps vsync on, so it stays smooth.
* The work gives the frame back inside the long loops: map tiles, custom enemies, animations, custom tiles and sprites, animated tiles, sounds, music, the editor's map list and previews, and **refresh data**.
* The fade to black before an overlay plays frame by frame too, instead of in a loop of its own.
* Meanwhile, the screen shows a picture of the frame taken when the overlay appeared, dimmed, with the overlay's text on top. The half-loaded game is never drawn.
* The overlays drawn over the game aren't frozen with it: notices, the FPS, battery and time overlays and the debug graphs keep updating and are drawn live on top, and they're left out of the frozen picture so they never show twice. F7, F8, F9 and F11 still switch them on and off while loading, with their usual slide. (Since v1.9.0, the FPS, memory, draw calls, battery and time overlays freeze while the work runs, and are drawn under the loading overlay's dimming and text: see **Warp Fades and Loading** under v1.9.0.)
* `drawhudstats()` draws the FPS, battery and time overlays and `hudoverlays_update(dt)` keeps notices, those overlays and the debug graphs going. `hudoverlays_keypressed(key)` handles their keys.
* Overlays ending in "..." now animate their dots: "", ".", "..", "...", then back to "", one step every 0.5 seconds (`OVERLAYTASK_DOTTIME`). The animation always starts from "". Only the dots that are showing are part of the text, so it's centred as it is at every step. This also covers the mappack menu's download overlay.
* The overlay's text is now in the middle of the screen. It used to be centred in a box worked out from the game's size and scale, which is off-centre whenever the window is bigger than that (fullscreen without the resizable scale). `centerprintscreen` now measures what it's drawn on (`getproperwindowsize`), and the overlay dims all of it.
* This uses coroutines on the main thread rather than `love.thread`. A LÖVE thread has its own Lua state, so it can't see or change the game's tables, and it can't make images or canvases, which is what all of this work does.
* Overlays shown before the game has finished starting up still work the old way: one frame, then the work runs straight through.

#### 🧱 Background Loading Functions

* `overlayyield(force)` gives the frame back when background work has used up its share of it (always, with `force`). Outside of background work it does nothing, so any long loop can call it.
* `overlaytask_canyield()` says whether the code running now is background work that can give the frame back.
* `overlay_animatedtext(text, start)` returns a text with its "..." animated from `start`.
* `overlaytask_install()` wraps LÖVE's callbacks so they can run in the background. `love.load` runs it last.
* `quit`, `resize` and `visible` are never run in the background, so quitting always finishes before the window closes.

#### ⌨️ Keys Pressed While Loading

Keys pressed while a loading overlay is up are no longer lost.

* Every key pressed while the work runs is added to the end of a queue. The overlay keys (F7, F8, F9 and F11) still work straight away and aren't queued.
* Once the work is done, the nth key of the queue is pressed on the nth frame after the end: the first key on the first frame, the second on the second, and so on. A key pressed 5 times is pressed 5 times.
* A key held down only counts once. Its repeats aren't added.
* Each pressed key is let go of on the frame after, unless you're still holding it down. Then it's let go of when you really let go. Until it's let go of, `love.keyboard.isDown` says it's down.
* If a pressed key starts another load (Enter on a menu, for example), the rest of the queue waits for it. Its frames count again from 1 once that load ends, and keys pressed during it are added to the end.

#### 🚪 Alt+F4

* **Alt+F4** now closes the game straight away, even in the middle of a load. It's never added to the queue, and it doesn't wait for the work to finish. Left or right Alt both work.
* The game still shuts down the normal way, so online play is left and the log is still dumped.

#### 🧱 Key Queue Functions

* `overlaykeyqueue` holds every key pressed while the work ran and not pressed yet, as `{key, scancode}`, oldest first.
* `overlaykeys_play()` lets go of the key pressed on the last frame, then presses the next one in the queue. `overlaytask.lua` runs it once a frame, before the game updates, whenever the game isn't frozen.

#### 🗂️ Options Tab Picker

The options menu's row of tab names (**controls**, **skins**, **misc.** and **cheat**) is now a dropdown.

* It's 205 pixels wide and sits 4 pixels in from the top left corner of the options box, where the controls tab's highlight used to start.
* Picking a tab from it switches to that tab with the usual slide.
* With the keyboard on the tab row, the dropdown looks hovered. Left and Right (or A and D) still switch tabs, and the new tab's name slides into the header like any dropdown changed without the mouse. Enter (or Space) opens it, Up and Down move through it, Enter picks and Escape closes it.
* While it's open, the other keys don't change anything under it.
* Its list opens over the tab below it, and it can still be used while the tabs are sliding.

#### 🎯 Centred Dropdowns

Every dropdown's options are now drawn in the middle of their row instead of at its left edge.

* This includes the option shown in the header, which is centred in the part left of the divider, and the copy of the header at the top of a list too long for the screen.
* An option too long for its row still starts at the left edge, the same as before.
* Custom enemy options keep their icon right before their name.
* Graphical dropdowns (like the skins tab's characters, hats and colours) draw their own options and aren't changed. Neither are right-click menus.

#### 🧱 Enemy Functions

* `enemies_loadkey()` returns everything `enemies_load` depends on besides the enemy files: the mappack, whether it uses custom enemies, `donotcategoriseenemyfolders` and the players' characters. `enemies_load` keeps the last one in `enemiesloadedkey`.
* `refreshcustomenemies()` is what **refresh data** runs.
* `refreshcustombackgrounds()` is what the backgrounds tab's **refresh data** runs. `clearbackgroundcache()` lets go of the kept background and foreground pictures, so the next load decodes them again.

#### 🧱 Map Functions

* `loadeditormapcache()` reads which maps exist and loads their previews. Opening the Course Maker from the menu runs it, in place of `loadeditormetadata()`, which it now runs itself.
* `editormapcache_updatemap(filename)` reads one map's entry again (`filename` without `.txt`, like `"1-2_3"`). `savemap` runs it after writing the map.
* `editormapcache_updatepreview(levelstring)` does the same for one preview (`levelstring` like `"1~2~3"`).
* `refresheditormaps()` is what the maps tab's **refresh data** runs.
* `getmaps()` builds the map buttons from the cache instead of checking every map file. With `automaticmapreload` on, it runs `loadeditormapcache()` first every time.

#### ⏸️ Pausing While Testing

Testing a course from the Course Maker now pauses like normal play.

* The pause key (Escape, or whatever pause is bound to, on a keyboard or a controller) opens the pause menu instead of going straight back to the Course Maker. Pressing it again closes the menu.
* The game also pauses when its window loses focus while testing, unless `dontpauseonunfocus` is on.
* **Quit to menu** in the pause menu goes back to the Course Maker while testing, instead of the main menu.
* While testing, the pause menu shows **stop testing level** where **save game** (or **suspend**) usually is. Picking it goes straight back to the Course Maker, without a prompt. A label too long for the menu's left column is split over two lines at a space, so it doesn't run into **controls**. Testing a course never saves the game.
* The pause menu stays on screen through the fade back to the Course Maker, whichever way testing is stopped. After **yes** in the **quit to menu?** prompt, the prompt stays up through the fade, so the pause menu under it doesn't look usable again before the Course Maker loads.

#### ⏹️ Stop Testing Course

The "TESTING COURSE - PRESS ESC TO RETURN" text at the bottom of the screen is now a **stop testing level** button ("stop testing course" in Better English). Its text comes from the `"stop testing level"` key in the language files.

* It sits in the middle of the bottom of the screen, with its bottom edge 4 pixels above the bottom of the game.
* Clicking it goes back to the Course Maker, the same way Escape used to.
* It stays on screen after it's clicked, squashed, and fades to black with the rest of the screen. It only goes once the Course Maker has loaded. If the game was paused, the pause menu stays up through the fade too.
* It works while playing and while the pause menu is open. It fades out while a pause menu prompt or the controls popup is showing, and fades back in once they close.
* Clicking it doesn't shoot a portal, and the click doesn't reach anything in the Course Maker once it opens.
* Its label is translated into every language the game has.

#### ⚙️ Pause Menu Settings

The right side of the pause menu now has more of the misc. tab's settings. From top to bottom:

* **controls:** with **edit** under it, as before.
* **joy deadzone:** with the same slider as in options, under its label. Left and Right change it by 5%, and a red notice warns when it goes below 10%.
* **scale:** with a dropdown at the end of its line: *1 to *4, or resizable. Left and Right step through them the same way as in options.
* **letterbox:** with a checkbox at the end of its line. Left, Right and Enter toggle it.
* **shader1:** and **shader2:**, which were already there, now come after letterbox.

Every change saves the game straight away, like in options. The row selected with the keyboard looks hovered. The left side of the pause menu hasn't changed.

#### 💾 Settings Backup

Mari0 AE and Legendary Edition share `alesans_entities/options.txt`. When Mari0 AE saves it, everything it doesn't know is lost: the second, third and fourth keybind pages, the accessibility settings and the other Legendary Edition settings. Legendary Edition now keeps a backup that Mari0 AE never touches.

* Every time Legendary Edition saves `options.txt`, it starts the file with `savedby:mari0_le;`, and writes the same file to `alesans_entities/options_le_backup.txt`. Mari0 AE ignores the marker when it reads the file, and leaves it out when it saves.
* When the game starts, the backup is only used if both of these are true:
  * `options.txt` doesn't start with the marker, so Mari0 AE saved it last.
  * The backup does start with it, so Legendary Edition saved it.
* Then the settings are read from the backup instead, a notice says "mari0 ae changed your settings. restored them from the legendary edition backup!", and `options.txt` is saved again straight away, with the marker.
* If Legendary Edition saved `options.txt` last, the backup isn't used, even if it's different.
* Coming from Mari0 AE for the first time, there's no backup yet, so `options.txt` is read as it is. Legendary Edition then marks it and makes the backup.
* Settings changed in Mari0 AE after that aren't carried over: the backup's settings are used instead.

For anyone working with the settings code: `readoptionsfile()` is what `loadconfig` reads, `OPTIONS_LE_MARKER` is the marker and `OPTIONS_LE_BACKUP` is the backup's path.

#### 🗂️ Local Nitpick Loading

Mappacks can now have their own nitpicks. Put a `nitpicks.json` in the mappack's folder (`<mappack folder>/<mappack>/nitpicks.json`, next to `settings.txt`), written the same way as the global `alesans_entities/nitpicks.json`.

* Whenever the mappack's settings load (starting or continuing a game, opening the Course Maker, online play), the game runs `loadnitpicks()` again with the mappack's file on top of the global one.
* Only the nitpicks the mappack's file lists are changed. Every other nitpick keeps its value from the global `nitpicks.json`. For example, a mappack file with just `{"nomusic": false}` turns the music back on for that mappack and leaves everything else as the player set it.
* If the mappack has no `nitpicks.json`, every nitpick goes back to its value from the global file. Nothing is read again while neither the mappack nor the last one had a file, so nitpicks switched with F7, F8 or F9 stay how they are.
* Going back to the menu, the daily challenge and the minigames always use the global nitpicks.
* Nitpicks that are also accessibility settings (smooth camera, infinite lives, the physics and camera ones) follow the mappack's file when it lists them, and the player's setting otherwise. The settings themselves aren't changed or saved, so they come back once you leave the mappack.
* Taking `noportalgun` or `mariomakergravity` out goes back to the portal gun and the normal fall speed.
* A few nitpicks only work at startup, so they're only read from the global file: `console`, `androidversion`, `pcversion`, `hideandroidbuttons`, `dpifix` and `letterbox`.
* A broken mappack `nitpicks.json` counts as missing, instead of crashing.

For anyone working with the nitpicks code:

* `loadnitpicks(localpath)` reads the global file, puts `localpath` over it if it's there, and sets the nitpicks. Without `localpath`, only the global file is used.
* `readnitpicksfile(path)` returns a nitpicks file's table with its keys in lowercase, or `nil` if it isn't there or isn't valid JSON.
* `loadlocalnitpicks()` loads the open mappack's file. `loadmappacksettings` runs it first.
* `restoreglobalnitpicks()` puts the global nitpicks back after a mappack's were used. `menu_load` runs it, and so does `game_load` for the daily challenge and minigames.
* `accessibility_afterlocalnitpicks(loc)` lets the nitpicks in `loc` replace their accessibility settings, and puts the settings back for the rest.

#### ♿ Accessibility

A new **accessibility** tab in the options menu, after **cheat** in the tab picker, and the same settings on a new page of the pause menu. Both list them in categories, with each setting's label indented under its category and its widget at the end of the line:

```
motion:
    reduce motion          [ ]
    screen shake           [====100%]
    shake direction
    [both            v]
    smooth camera          [ ]
display:
    ...
```

There are eight categories: **motion**, **display**, **gameplay**, **physics**, **assists**, **camera**, **controls** and **notices**.

A setting that does nothing because of another one (skip course after ... deaths while never skip automatically is ticked, rapid hold execution while hold to fire is off, backward smoothing while smooth camera is off, horizontal splitscreen viewports while splitscreen multiplayer is off) is greyed out: its label and widget are dimmed, and it doesn't take clicks or keys until the other setting allows it. A label too long for its line wraps beside a checkbox. A slider or dropdown that doesn't fit next to its label goes on the line under it. Both pages are taller than the space they have, so they scroll, with a GUI scrollbar at their right edge that can be dragged like any other. The mouse wheel scrolls them too, and the setting the keyboard is on always scrolls into view, with the scrollbar following. Settings scrolled out of view can't be clicked.

Every change saves straight away. They're saved in `options.txt` as `a11y_<name>:<value>`, and **Reset All Settings** puts them all back to their defaults.

**Motion**

* **Reduce motion:** Animations that scale things fade them instead. Popups, the pause menu, prompts, dropdown lists, right-click menus, tooltips, the editor panels, the checkbox tick and the intro's author name all appear at their full size and fade in and out. Buttons and other GUI elements no longer lean towards the mouse, squash when pressed or wobble back with a jelly.
* **Screen shake:** How strong screen shake is, from 25% to 100% in steps of 5%. 100% by default.
* **Shake direction:** Which way the screen shakes: vertical, horizontal or both. Both by default.
* **Smooth camera:** The `camerasmoothing` nitpick as a setting. The first time the game starts, it's set to whatever the nitpick says. From then on, the setting decides, and **Reset All Settings** takes it from the nitpick again.
* **Backward smoothing:** The `backwardsmoothing` nitpick as a setting, started from the nitpick the same way. It's greyed out while smooth camera is off. If it's on without smooth camera when the game starts, a red notice says "backward smoothing needs smooth camera: turn on smooth camera to use it!".

**Display**

* **Reduce transparency:** Glass panels no longer blur what's behind them. They're drawn as solid panes in their own colour, so menus look plainer and are easier to read over a busy course. Highlights and dividers keep their own look.
* **Increase contrast:** Like iOS's Increase Contrast: glass panels are darker and more solid, their rims are brighter and stronger, highlights are easier to see, and grey text (unselected options, hints) is drawn much brighter.
* **Colour filter:** None, protanopia, deuteranopia or tritanopia. The whole frame goes through a daltonisation filter that moves the colours someone with that colour vision deficiency would lose into ones they can tell apart. Everything is filtered, including menus, the HUD, notices and shaders.
* **HUD outline:** Outlines the HUD in every mappack, the same as a mappack with `hudoutline` on. Score notes (the points and 1-ups that float up) get a black outline too, whenever the HUD is outlined. The mappack's own `hudoutline` setting isn't changed.
* **Text cursor:** How wide a text input's cursor is: normal (2 pixels), large (3) or extra large (4). This also covers a slider's cursor while you type a value into it.
* **Reduce flashing:** A Starman no longer flashes the player through colours. They keep their own colours, with a rainbow glow over them like in the Super Mario Maker series. The glow is a copy of the player's whole picture, hat included, coloured entirely with `rainbow()` and drawn on top with additive (glow) blending, pulsing gently. It only moves while the player updates, so it stops while the game is paused, and it slows down with **Game speed**. Only the Starman changes.
* **Player indicator:** "P1" (or P2, P3, P4) with "↓" under it above every player, in that player's colour with a black outline. Each line is centred on the player.
* **Aim line:** The portal gun's dots are replaced by a solid line with a black outline, from the portal gun to where the portal would open, in the colour of the player's first portal. Where a portal can't open, the line is red and ends in a red cross. The crosshair on the surface still shows.
* **Low time warning:** Once the timer drops below 100, it turns red and pulses, so the warning doesn't depend on hearing the "hurry" sound. It doesn't show with infinite time, in courses without a timer, or in the Course Maker.

**Gameplay**

* **Game speed:** How fast gameplay runs, from 25% to 100% in steps of 5%. 100% by default. Everything in a course slows down together, including the timer. The pause menu, its prompts and the menus run at normal speed, and so does the Course Maker while editing. Testing a course uses the setting. Online play always runs at 100%.
* **Half-opaque blink:** A player blinking after a hit is drawn at half opacity the whole time instead of blinking. The player is drawn as one picture first, so their colours, hat and other layers fade together instead of showing through each other.

**Physics**

Nitpicks as settings. Like smooth camera, each one starts as its nitpick the first time the game starts. From then on, the setting decides, and **Reset All Settings** takes it from the nitpick again.

* **SMW water physics:** `smwwaterphysics`.
* **Consistent vine speed:** `consistentvinespeed`.
* **Modern size change animation:** `modernsizechangeanimation`.
* **SMBX2-styled size change animation:** `dontfreezeonsizechange`.
* **No air speed cap:** `noairspeedcap`.
* **Inertia physics:** `inertiaphysics`.
* **Easy pause buffer inputs:** `easypausebufferinputs`.

**Assists**

* **Jump buffer:** Pressing jump up to 0.15 seconds before landing jumps as soon as you land. If jump was let go of by then, it's a short hop, the same as tapping jump. A press in the air that does something (a double jump, a raccoon flap, a swim stroke) isn't remembered.
* **Coyote time:** For 0.1 seconds after walking off a ledge, you can still jump as if you were on the ground. It doesn't apply after a jump, underwater, or on vines and fences.
* **Pit rescue:** Falling out of the bottom of the level puts you back on the last solid ground you stood on, blinking as if you'd been hit. A powered-up player drops one size (or loses their shoe, helmet or Yoshi, like any hit). A small player stays small instead of dying, and a player who can't be hurt (blinking or with a Starman) is just put back. It doesn't apply in the Course Maker, in minigames, in autoscrolling courses or once the course is finished.
* **Respawn where you died:** After everyone dies, the next try starts on the last solid ground you stood on in that course and area, instead of the start or a checkpoint. A new course, or a game over, starts as usual. It doesn't apply in minigames or the daily challenge.
* **Generous stomps:** Running into an enemy's side while you're coming down with your feet above its middle counts as landing on it, so clipping its edge stomps it instead of hurting you. Enemies that hurt you from above still do.
* **Infinite lives** and **Infinite time:** The `alwaysinfinitelives` and `alwaysinfinitetime` nitpicks as settings, including what they do in the minigames. The first time the game starts, they're set to whatever the nitpicks say. From then on, the settings decide, and **Reset All Settings** takes them from the nitpicks again. The cheat tab's switches still work for the session.
* **Never skip automatically:** Ticked by default. While it's ticked, the pause menu always offers a **skip course** button next to **accessibility**, which goes straight to the next course, the same way finishing it would. The number below is greyed out, since only the automatic skip uses it.
* **Skip course after ... deaths:** Only while never skip automatically is unticked. The course is skipped by itself on the death that reaches this number, with a notice saying so, instead of starting the course again. It's from 5 to 100, 10 by default. It isn't skipped by itself on the last life: that's a game over, as usual, and the pause menu offers **skip course** once that many deaths have been reached. The number is a text input like the Course Maker's colour inputs: click it and type a number (Enter sets it), or drag it left and right. A number outside 5 to 100 is moved into it, and anything that isn't a number puts the old one back with a red notice. With the keyboard, Left and Right change it by 1, and Enter selects it to type over. In English it reads "skip level after ... deaths", since English says "level" where Better English says "course".
* Skipping never happens, and the button never shows, while testing a course from the Course Maker, in minigames, in the daily challenge or online.

**Camera**

Nitpicks as settings, started from them the same way as the physics ones.

* **Completely centered camera:** `completelycenteredcamera`.
* **Modern multiplayer camera:** `modernmultiplayercamera`.
* **Splitscreen multiplayer:** `splitscreenmultiplayer`. Rival Rumble Royale still keeps split screen on for the whole battle. Changing this setting during a battle takes effect once the battle ends.
* **Horizontal splitscreen viewports:** `horizontalsplitscreenviewports`. It's greyed out while splitscreen multiplayer is off.

**Controls**

* **Toggle run:** Pressing run starts running, and pressing it again stops. Anything that needs run held (the Tanooki statue, carrying things) acts as if it's held while it's on.
* **Hold to swim:** Holding jump underwater keeps swimming upwards, a stroke every 0.3 seconds, instead of needing a press for each stroke. Frog Mario is unaffected.
* **Hold to fire:** Holding run keeps throwing fireballs, iceballs, superballs, hammers, boomerangs and custom power-up projectiles, one every 0.3 seconds, within the usual limit on how many can be out at once. It only repeats throws: tail whips, picking things up, Cappy and Yoshi still need a press each time. It works in a Goomba shoe, stiletto, dry bones shell or cloud too, even with Up held: the repeated throws never take the shoe off, only pressing Up and Run yourself does. With toggle run on, it's the run button itself that has to be held.
* **Rapid hold execution:** With hold to fire on, a throw is tried every frame instead of every 0.3 seconds, so a new projectile goes out as soon as there's room for one under the usual limit. It's greyed out while hold to fire is off.

**Notices**

* **Click to dismiss:** Notices slide in and stay until you click them, with no time limit. Clicking one slides it away.

**Options menu**

* Pick **accessibility** from the tab picker, or press Right on the tab row from **cheat**. It slides in like the other tabs.
* Up and Down move through the settings. Left and Right move a slider by 5%, step through a dropdown's options, or tick and untick a checkbox. Enter ticks a checkbox or opens a dropdown.

**Pause menu**

* An **accessibility** button sits at the bottom of the pause menu. Pressing it, or pressing Down after the last option on the right (shader2) and then Down again from the button, slides the pause menu up and the accessibility page up from below.
* When **skip course** is on offer (see **Never skip automatically** above), its button sits next to **accessibility**. On the button row, Left and Right move between the two, and Enter presses the selected one.
* The accessibility page has two columns: motion, gameplay, physics and assists on the left, display, camera, controls and notices on the right. It scrolls, with its scrollbar on the right. Its keys work the same as in the options menu. The button at the bottom says **back** there.
* Pressing Up from the first setting, Escape (or the pause key), or **back** slides back to the pause menu, with the **accessibility** button selected. The pause menu always opens on its own page.
* Nothing on either page can be used while they slide.

All labels, categories and options are translated into every language the game has.

#### 🧱 Mario Maker Block Physics

A new nitpick, `mariomakerblockphysics`. **Generate Nitpicks File** adds it to an existing file.

* A block that's hit doesn't only move up and back down: it grows from its middle as it goes up, to 1.25 times its size at the top of the bounce (`mmblockbouncescale` in `variables.lua`), and shrinks back as it comes down. Every flip block type does too: flip blocks, action blocks, switch blocks, propeller boxes and cannon boxes. Note blocks only move, like before.
* An item inside the block comes out once the block is back to its normal size, the same moment the bounce ends. The block always grows first: the bounce's first step stops at the top, so a long frame can't skip straight to the end and let the item out without the block ever looking bigger.
* The sprout sound (or the vine sound) waits for the item too, and plays when it comes out instead of when the block is hit. Note blocks, and every block with the nitpick off, still play it straight away.
* Items take `mmmushroomtime` seconds (0.4 by default, in `variables.lua`) to come out of the block, instead of `mushroomtime` (0.7).
* Coins (and collectables) still come out straight away, as soon as the block is hit.
* `drawbouncetile(img, quad, x, y, bouncescale)` draws a tile scaled from its middle. `blockbouncescales(bounce)` says whether a bouncing block scales (the nitpick is on and it isn't a note block), and `sproutsound(bounce, sound)` plays an item's sound straight away or keeps it for when the item comes out. `classicmushroomtime` keeps the normal `mushroomtime`, so it goes back to it with the nitpick off.

#### 🚪 Locked Doors

* Opening a key door with a key now stops you in front of it. Your controls are turned off, your speed goes to 0 and you can't be hurt. After `lockeddoorentrywait` seconds (0.5 by default, in `variables.lua`), you go in.
* The wait only counts while you're updating, so pausing doesn't use it up, and it holds still while your size is changing. If you die, or something else takes you over first, the wait is called off.
* If the door can't be entered when the wait is over (in multiplayer, when everyone has to take another one), your controls come back.
* P-doors and key doors now work like normal doors when you hold Up while walking into them: an open one lets you in, and a locked key door opens with your key. Before, Up had to be pressed while standing in front of them.
* `mario:trylockeddoor(x, y)` goes through or opens the P-door or key door at `x`, `y`, and returns `true` if it did either.

#### 🪓 Axe Cutscene

Grabbing the axe at the end of a castle now plays a new cutscene. Every new timing is in `variables.lua`.

* The axe disappears and `grabsound` plays. The music keeps going.
* Every enemy that isn't on screen is deleted straight away, including ones with `resistseverything` or `resistsenemykill`.
* Every enemy stops where it is, not just Bowser, and its animation stops too. This covers built-in and custom enemies, Thwomps, Fuzzies, Amps, Bullet Bills, Banzai Bills, King Bills and Podoboos.
* Everything in the course freezes for `beforebridgebreaktime` seconds (0.5 by default). Nothing moves or animates except the cutscene. The camera stays where it is from the moment the axe is grabbed until the last bridge block is gone.
* Then the bridge breaks one block at a time, at the same speed as before. It always breaks now, even when there's no boss or the boss was already beaten with fireballs. Before, the cutscene skipped straight to the walk in that case.
* While the bridge breaks, no enemy updates at all, including ones with `resistseverything` or `resistsenemykill` and anything that appears in the meantime. Nothing walks, shoots, jumps, falls or animates, and Bowser no longer taps his feet.
* Once the last block is gone:
  * Enemies with `resistseverything` or `resistsenemykill` carry on like normal, from where they stopped.
  * The other enemies turn to face the player who grabbed the axe and stay completely still. Their animation starts over and plays `enemycastlefallanimspeed` times faster (2 by default). Anything their animation would spawn or play is taken straight back out. Enemies whose animation is flipping their sprite left and right (Goombas, Spike Balls and custom enemies with `"animationtype": "mirror"`) keep flipping instead of facing the player, since that's their animation. Enemies in their shell keep the sprite they had. Boom Boom always shows his moving animation, at the same doubled speed, unless he's stomped or dead.
  * The player who grabbed the axe can move again, but their controls stay off. Their speed goes to 0 and any jump stops, so they drop straight down if they were in the air. Other players aren't affected.
  * `turnafteraxeland` seconds (0.25) later, that player turns to face left, whether they've landed or not.
* `beforeenemyfalltime` seconds (1) after the bridge is gone, every still enemy is made to fall, and `bowserfallsound` plays on that same frame. Each one is made active, stops being static (even ones that don't normally fall), has its `customtimer` and `customtrigger` switched off, and falls straight through everything, since it ignores collisions while it falls. They all fall the same way Bowser does, with `bowsergravity` and at most `bowserfallspeed`, so they fall together.
* Either way, the music stops at that moment, only if any enemy falls. With no still enemies, everything below happens the same way, just without `bowserfallsound`.
* `beforeaxeplaytime` seconds (1) after that, the player walks to the end of the course and the course end sound plays, like before. Toad's lines show at the same times as before, counted from the start of the walk.
* `aftercastleendtime` seconds (2) after the course end sound finishes, `scoreringsound` plays and the time left is added to the score, the same way as at the flagpole. The next course loads as soon as it's done, or straight away if there's no time left.
* Falling into water during the cutscene, or walking through an underwater castle, now uses underwater physics: water gravity, slowed speed and the underwater walking speed. Before, the player fell as if there were no water.
* Falling in water during the cutscene plays the swim falling animation, the same as falling in water during normal play. Out of water, it's the regular falling animation.
* The final castle's ending (the princess's lines and pressing a button to finish) is the same as before.

#### 🧱 Axe Cutscene Functions

* `axefreezetimer` is how long the freeze has left. While it's set, `game_update` only updates the player who grabbed the axe.
* `axecamerablocked` is `true` from grabbing the axe until the bridge is gone. While it's on, `game_update` skips `game_updatecamera(dt)`.
* `game_updatecamera(dt)` is the camera part of `game_update` (scrolling, autoscroll, camera stoppers, splitscreen viewports, pans, smoothing and the tile batches), in its own function so it can be skipped while `axecamerablocked` is on.
* `mario:axedeleteoffscreenenemies()` deletes every enemy that isn't on screen when the axe is grabbed, the same way the game deletes objects.
* `mario:axeholdenemies()` stops every enemy for the cutscene (except ones with `resistseverything` or `resistsenemykill`) and marks it `axeheld`. `game_update` doesn't run the update of an enemy marked `axeheld`, so it only has physics left.
* `mario:axepauseenemies()` stops every enemy while the bridge breaks, including the ones that aren't held. It sets `axeenemiespaused`, so `game_update` skips the update of every enemy table, and makes the enemies that aren't held inactive so they don't move. `mario:axeunpauseenemies()` puts them back when the bridge is gone.
* `mario:axefaceenemies()` turns the stopped enemies to face the player, stops them moving and starts their animation over: every animation timer goes back to 0, and custom enemies go back to their first frame. `axefacingreversed` lists the built-in enemies whose sprites face right by default, so they're turned the other way.
* `mario:axeanimateenemies(dt)` runs every stopped enemy's own update at `enemycastlefallanimspeed` times the speed, then puts back everything except the fields in `axeanimfields` (`quad`, `frame`, `animationtimer` and so on). Sounds are muted while it runs, and anything spawned is removed. An enemy whose animation uses another field needs that field added to `axeanimfields`.
* `mario:axedropenemies()` makes every still enemy fall: active, not static, no `customtimer` or `customtrigger`, Bowser's gravity, and a collision mask that ignores every category (`axenocollisionmask`) so it falls through everything. It returns `true` if it made any enemy fall.
* `mario:axecapfalls()` keeps every dropped enemy at `bowserfallspeed` at most, every frame. Their own updates are off, so this does what Bowser's update normally does for him.
* An enemy class can have its own cutscene animation: an `axeanimation(dt)` method (with `dt` already sped up by `enemycastlefallanimspeed`). `mario:axeanimateenemies(dt)` calls it instead of the enemy's update. Bowser has one (`bowser:axeanimation(dt)` in `enemies/bowser.lua`), which only runs his walk animation, so nothing else from his update can happen during the cutscene.
* `axemirroranimated(kind, v)` says whether an enemy's animation flips its sprite left and right. For those, `mario:axeanimateenemies(dt)` keeps the direction their update gives them.
* `mario:axeenemiesfell(fallsound)` stops the music, plays `bowserfallsound` if `fallsound` is `true`, and starts the wait before the walk.
* `mario:axeenableplayer()` gives the axe player their physics back without controls, and `mario:axeplayerlanding()` puts them in their standing pose once they've landed.
* `mario:axeturnupdate(dt)` turns the axe player left `turnafteraxeland` seconds after the bridge is gone.
* `mario:axestartcastle()` starts the walk and the course end sound.
* `mario:axewaterphysics()` switches the axe player to underwater physics and back. It runs `mario:cutscenewater()`, then keeps the player at the underwater walking speed at most while in water.
* `castleanimationchaindisappear`, `castleanimationbowserframedelay` and `castleanimationnextlevel` are no longer used.

#### 🧱 Cutscene Functions

The flag, the axe and animation walks (`mario:animationwalk(dir, speed)`) skip the player's normal update, water check included, so they share these instead:

* `mario:cutscenewater()` is the water check for cutscenes. It dives into and out of water tiles, and gives the player underwater gravity while they're in water: in an underwater course, in a water tile, or in rising water. It returns `true` while the player is in water.
* `mario:cutscenefall(dt)` plays the falling animation while the player is in the air: the swim falling animation in water, and the regular falling animation out of it. Once they land, it puts them back to running, or standing if they aren't moving. It returns `true` while the player is in the air.
* `mario:swimanimation(dt)` is the swim animation from `mario:underwatermovement(dt)`, in its own function so cutscenes can use it too.

#### ⌨️ Text Input Keys

Every GUI text input now takes the usual editing keys:

* **Ctrl+←** and **Ctrl+→** jump a word at a time. A word is a run of letters, numbers and underscores, or a run of symbols, and spaces are skipped.
* **Ctrl+Backspace** deletes back to the start of the word before the cursor, and **Ctrl+Delete** deletes up to the start of the next one.
* **Delete** deletes the character after the cursor.
* **Home** and **End** go to the start and end of the text. In a text input with more than one row, they go to the start and end of the row the cursor is on.
* **Ctrl+Home** and **Ctrl+End** always go to the start and end of the whole text.
* With text selected, **Delete**, **Ctrl+Backspace** and **Ctrl+Delete** delete the selection.
* Holding **Shift** with any of the movement keys selects text, the same as **Shift+←** and **Shift+→**.

#### 🧱 GUI Functions

* `pausemenu_wraplabel(text, maxchars)` splits a pause menu label into lines of at most `maxchars` characters, at spaces.
* `accessibility.lua` holds the accessibility settings (`accessibility.<name>`), what they do, and the categorised layout both menus use. `accessibility_set(name, value)` changes a setting and saves it.
* `motion_scale(sx, sy)` is `love.graphics.scale` for an animation: with reduce motion on, it fades everything drawn until the matching `love.graphics.pop` instead of scaling it. `motion_zoom(zoom)` is 1 with reduce motion. Use them for any new pop-in or zoom animation.
* `graphicsalphamult` fades everything drawn while it's below 1: `love.graphics.setColor` multiplies the alpha by it and `getColor` divides it back out, and it goes back to what it was at the matching `pop`.
* `hudoutlined()` says whether the HUD is outlined (the mappack's `hudoutline` or the setting). `drawoutlined(fn)` draws something with a black outline a pixel wide.
* `accessibility_playerupdate(p, dt)` runs every frame for every player (jump buffer, coyote time, hold to swim, hold to fire). `accessibility_safeground(p)` remembers where a player last stood on solid ground, and `accessibility_pitrescue(p)` puts them back there.
* `accessibility_canskip()` says whether a course can be skipped (enough deaths on it), `accessibility_skipcourse()` skips it from the pause menu, and `accessibility_autoskip()` skips it by itself after a death when never skip automatically is unticked.
* `pausemenu_setpage(page)` slides the pause menu to page 1 (itself) or 2 (accessibility). `pausemenu_a11yrow()` is the keyboard's row for the **accessibility** button.
* `notice.mousepressed(x, y)` dismisses the notice under the mouse when notices stay until clicked.
* `PAUSERIGHT` holds the layout of the pause menu's right side, and `pausemenu_rightrow(name)` gives the `pausemenuselected` value of one of its rows (`"controls"`, `"deadzone"`, `"scale"`, `"letterbox"`, `"shader1"` or `"shader2"`).
* `pausemenu_setscale(i)`, `pausemenu_setletterbox(v)` and `pausemenu_setshader(slot, i)` change those settings from the pause menu and save them.

* `guielement:resetanimation()` starts a right-click menu's opening animation over.
* A slider's `drawtrack(self, x, y, w, h, radius, alpha)` now paints its colours inside the slider's glass track instead of drawing the whole track. It gets the box a game pixel in from the track's edge, fills all of it with colours at `alpha` (`SLIDER_TRACKPAINTALPHA`, 225), and the slider cuts the paint to the glass's rounded shape and lays the glass's rim back over it.
* `guielement:closeanimated()` closes a right-click menu with its closing animation, and `guielement:isclosing()` is true until it's finished, so the menu can be drawn while `active` is `false`.
* A right-click menu with `centerentries` set to `true` draws its title and options in the middle of their rows.
* `stoptestingbutton_draw()`, `stoptestingbutton_update(dt)`, `stoptestingbutton_mousepressed(x, y, button)` and `stoptestingbutton_mousereleased(x, y, button)` run the **stop testing course** button. `stoptestingbutton_click()` is what it runs when clicked.

### 🐛 Bug Fixes

* In Rival Rumble Royale, sudden death can no longer leave split screen on after the battle. Starting sudden death saved the split screen setting again, which could happen while the battle was still forcing it on. Now the setting saved when the battle started is kept.
* Music now plays again after the volume is turned up from 0%. Before, setting the volume to 0% and later changing it to any other volume left the music silent.
* `starmusic-intro.ogg` and `princessmusic-intro.ogg` now actually play. Before, built-in music only ever loaded its `-fast` version, and a mappack's star and princess themes were loaded without looking for an intro, so both themes always started without one.
* A mappack star theme with `starmusic-intro.ogg` but no `starmusic-fast.ogg` no longer plays an intro before the fast star theme only. Now the intro plays before the normal one as well.
* With **Continue subzone music** on, going into a subzone while the fast star theme was playing kept it playing as the course music. Now any version of the star theme counts, so the course's own music starts.
* Deleting a map from the **Maps** tab's right-click menu now takes its preview off the button straight away. Before, the deleted map's preview stayed on its button until the Course Maker was opened from the menu again.
* The **Maps** tab's right-click menu now pops out with its jelly every time it opens. Before, the animation only played the first time, and every menu after that appeared straight away.
* The **Maps** tab's right-click menu now animates closing too, instead of vanishing. Like a dropdown's options, it swells a little, then shrinks back into the corner it opened from over 0.2 seconds (`RIGHTCLICK_CLOSETIME`), with its width following its height. It stops taking clicks as soon as it starts closing, and right-clicking another map while it closes opens the new one straight away.
* While a right-click menu on an entity opens and closes in the Course Maker, the selected tile or entity is no longer drawn at the cursor, fading out and back in with the menu. It shows again once the menu has finished closing.
* Falling after the flagpole in an underwater course now uses underwater gravity. Before, the player fell as fast as they would out of water. Water tiles and rising water count too.
* Falling in water after the flagpole or in the axe cutscene now plays the swim falling animation, like normal. Before, the player kept their running or standing pose all the way down.
* Animation walks (an animation's walk action) only move the walking frames while the player is on the ground. Before, the player kept running in mid-air.
* Falling during an animation walk now plays the regular falling animation, or the swim falling animation with underwater gravity in water. Before, the walk skipped the water check, so walking into water didn't change anything.
* Landing after a fall during the flagpole, axe or animation walk cutscenes now puts the player back in their running pose, or their standing pose if they aren't moving. Before, they could stay stuck in their falling pose until the cutscene ended.

### ✨ Improvements

* The music priority only restarts a theme when the right version isn't already playing. If it's checked again partway through an intro (when the low time sound ends, or another player's star runs out), the intro keeps playing and the song still follows it.
* Removed the interval when adding points from the remaining timer at the end of a course. Points from the timer are now added without the previous delay between each one.
* The superball sounds are now fixed because I just had to remove the silence at the start.

#### 🛠️ Course Maker

* Loading a map in the Course Maker, or testing one, is faster. It no longer loads every custom enemy again each time. Enemies are only loaded again when the mappack or the players' characters change, and otherwise they just switch to the map's spriteset, the same as in normal play.
* Changes to enemy files made while the editor is open are now picked up with **refresh data** instead of by loading a map. Turn on `automaticenemyreload` to load them on every map load like before.
* Loading a map in the Course Maker no longer decodes its background and foreground pictures again when an earlier map already used them. Turn on `automaticbackgroundreload` to decode them on every map load like before.
* Loading a map, testing one and opening the editor panel no longer check every map file in the mappack. The map list is read when the Course Maker opens from the menu, and changes made outside the game are picked up with the **Maps** tab's **refresh data**. Turn on `automaticmapreload` to read them all again every time like before.
* **save level** in the **Maps** tab is now one line tall, so **refresh data** fits under it.
* The **Maps** tab's right-click menu draws its title and options (**copy**, **paste** and **delete**) in the middle of their rows.

#### 🎚️ Slider Tracks

* The skins tab's **coop portal 1 colour** and **coop portal 2 colour** sliders now have the same liquid glass track as every other slider, with the hue bar inside it. Before, the hue bar sat in a plain black box.
* The skins tab's red, green and blue sliders and the Font Renderer's colour sliders are glass the same way, with their gradients inside.
* None of these tracks has a black frame behind its colours any more. The glass's rim runs around the colours instead, and a little of the glass shows through them.
* Loading a map no longer reads and decodes every mappack animation again. Press the **Animations** tab's arrow button to pick up changes made to them outside the game, or turn on `automaticanimationreload` to read them on every map load like before.
* Loading a map that was already loaded no longer reads and parses its file again, unless the file or the tileset changed.

## v1.3.0

### 🧩 New Features

#### 🫧 Liquid Glass

The GUI is now made of liquid glass, in the style of iOS 26. The glass itself is in the new `guiglass.lua`.

* Every glass panel blurs whatever is already drawn behind it, but only inside its own rounded shape, so the blur is cut to exactly the part of the element you can see.
* The edges bend what's behind them like a lens, with a little colour split. A light rim runs along the edge, brightest at the top left with a softer glow on the bottom right, and a soft shadow sits underneath.
* An element's fill colour tints its glass and its border colour becomes the rim, so custom colours (the red save button, for example) still show.
* Corners are rounder: buttons, text inputs, checkboxes and dropdown headers use 0.3 of their shorter side. Slider and scrollbar handles are pill-shaped, or 0.3 for sliders with `buttonround`.
* This covers buttons, checkboxes, dropdowns, text inputs, sliders, scrollbars and right-click menus.

Glass also replaces the black boxes and outlines of things that aren't GUI elements:

* The world selection popup, the new game warning, the reset warning and the language menu.
* The pause menu and all of its prompts: quit to menu, quit to desktop, save game and save highscore.
* The pause menu's controls popup and both key prompts.
* Notices.
* The two tip boxes right of the mappack menu's lists (the mappack folder tip and the DLC tip).
* The controls tab's **F6** note.
* The minigames' description, settings and highscores boxes.
* The Course Maker's background. It's one big pane of glass over the course, lighter on the **Maps** tab like before. The elements on it read the course behind it, so they stand out from it.

Glass drawn on a canvas of its own reads what's on the canvas underneath. This keeps the mappack menu's pages glassy while they slide, and the Course Maker's panels while they zoom in and out. Before the fix, glass there came out as a solid tint.

#### 🧲 Motion

Every element now moves the same way.

* **Hover:** The element leans towards the mouse. It moves by 15% of the distance from its centre to the mouse, never more than an eighth of its diagonal (a quarter of the distance from its centre to a corner). The lean is lerped every frame, so it follows the mouse smoothly. Buttons still grow a little (1.03) and checkboxes pop up (1.12) while hovered.
* **Press:** Clicking an element squashes it wide (1.12 times as wide and 1/1.12 times as tall, so its area stays the same) on an ease-out curve over 0.2 seconds. It holds that shape until the mouse button comes up, wherever the mouse is by then, so moving the mouse away while holding doesn't let go early.
* **Jelly:** Once you let go, a spring wobbles the element back into shape.
* This works on buttons, checkboxes, dropdown headers, text inputs, and slider and scrollbar handles. Clicking a slider's track also squashes the handle it grabs. Handles don't lean while they're being dragged.
* A checkbox's tick still pops in when it's toggled.

#### 🔽 Dropdowns

* The header is one glass capsule with a thin divider before the arrow. The arrow turns over as the list opens and back as it closes.
* The list pops out of the header with a jelly, and each option pops in after it, one after another, starting with the one nearest the header. The gap between them is at most 0.022 seconds, and the whole cascade never takes more than 0.16 seconds, however long the list is.
* Closing runs the other way: the options furthest from the header shrink first, each swelling a little before it goes, then the panel follows 0.06 seconds later. Each shrink takes 0.2 seconds.
* The hovered option has a glass highlight that glides from option to option and fades in and out. Options keep their own colours instead of turning black on white.
* Lists taller than the screen still scroll, with a copy of the header at the top.
* Right-click menus pop out of the corner they opened at with a jelly. The picked option has a green highlight and the hovered one has a highlight that glides.

#### 🛠️ Course Properties

The Course Maker's **Course Properties** panel now opens and closes like a dropdown.

* Its button looks like a dropdown header, with the same divider and turning arrow. The button draws the arrow itself, so the `↓` at the end of its translated text is left out.
* The panel pops out of the button with the same jelly as a dropdown list, and its checkboxes pop in one after another. Closing shrinks them from the bottom up.
* Clicking anywhere outside the panel and its button closes it, like a dropdown.

#### 🖼️ Mappack and Minigame Icons

* Mappack icons (local and DLC), the "no icon" picture, the loading icon and the minigames' graphics now have rounded corners. Their radius is the frame's radius minus the 4 pixel gap around the icon, so the corners run alongside the frame's. A minigame's title and tagline are drawn on top and aren't cut.

#### ⚙️ Liquid Glass Settings

At the top of `guiglass.lua`:

* `guiglass.quality`:
  * `"full"`: the blur behind the glass is redone up to 60 times a second.
  * `"lite"`: redone 4 times a second. It looks the same, since the blur is always taken before any glass is drawn.
  * `"flat"`: no blur, just tinted glass.
  * `"auto"` (the default): see below.
* `guiglass.minfps` (200 by default): the frame rate `auto` aims for with vsync off. With vsync on, it aims for the monitor's refresh rate instead.
* `guiglass.enabled`: `false` is the same as `"flat"`.
* `guiglass.blur` (3), `guiglass.refraction` (1.6) and `guiglass.tintstrength` (0.42) set how blurry the glass is, how much its edges bend (both in game pixels) and how much of the fill colour is laid over it.

**Auto quality** watches the frame rate one second at a time:

* If the game stays below its target for 2 seconds while glass is on screen, it steps down from full to lite, or from lite to flat.
* A step is only kept if it makes the game at least 10% faster. If it doesn't, the slowdown is coming from something else: auto steps back and stops trying.
* Once a screen has less than half the glass panels it had when it stepped down (leaving the Course Maker, for example), it goes back to full.

#### 🧱 GUI

For anyone building menus:

* `guiglass.panel(x, y, w, h, r, options)` draws a glass panel where `love.graphics.rectangle("fill", x, y, w, h, r)` would go. Its options include `tint`, `tintstrength`, `rim`, `rimstrength`, `alpha`, `shadow`, `nobackdrop` (a tinted pane without the blur, for things inside another panel) and `base` (the glass on top of it reads what's behind it instead).
* `guiglass.box(x, y, w, h, r, alpha)` is a popup box: glass with a bright rim, in place of a black box with a white outline.
* `guiglass.pill(x, y, w, h, r, color)` is a cheap tinted pane, like a dropdown's highlight.
* `guiglass.push(element, cx, cy, w, h, hovering, options)` and `guiglass.pop()` give anything drawn between them an element's lean, squash and jelly.
* `guiglass.beginround(x, y, w, h, r)` and `guiglass.endround()` cut everything drawn between them to a box with rounded corners. `guiglass.insetradius(button, inset)` gives the radius that runs alongside a button's corners.
* `guielement.drawdroppanel(owner, open, x, y, w, h, rows, options)` draws a panel that opens and closes like a dropdown list, with each row popping in after the last.
* A button with `droparrow` (a function that returns how far it's open, from 0 to 1) ends with a dropdown's divider and turning arrow.
* `element:mousepos()` gives the mouse in the element's own coordinates.

#### 🕹️ Konami Code

* Typing the Konami code in the menus now also unlocks every world in the open mappack, on top of unlocking cheats. Every world can then be picked straight away in the world selection popup.
* Only worlds that actually exist (with a `N-1.txt` course) are unlocked, so the popup never offers a world that can't load.
* The unlocked worlds are saved straight away, like the cheats. A second notice, "All worlds unlocked!", shows under "Cheats unlocked!" whenever at least one new world was unlocked.

### ✨ Improvements

* The pause menu's controls popup now shows the **F6** note to the right of the popup, in a glass box centred halfway down the screen, like the note in the options menu. Before, it was squeezed in under the popup's title. Its lines wrap to fit the box.
* Each canvas is blurred once a frame and every glass panel on it reads that blur. It's only blurred again when a panel would sit on top of glass drawn since, like an open dropdown over the buttons below it. Slider tracks don't count, so their handles don't make it blur again.
* The blur is done at the game's own resolution (400x224), so it costs the same however big the window is.
* The middle of a glass panel only reads and tints the blur. The bending, colour split and rim are only worked out in a band along the edge, at most 6 game pixels wide.
* When the window isn't resizable, the frame is drawn to a canvas first so the glass can read it back. This only happens while glass with a blur has been on screen in the last 30 frames, and never in flat mode, so plain gameplay draws straight to the window. A menu's first frame on screen shows its glass without the blur.

### ❌ Removals

* The mappack icon border (`graphics/GUI/mappackoverlay.png`) is no longer drawn or loaded. The file is no longer there.
* Buttons no longer zoom in and out when pressed, and the Course Maker's scroll factor sliders no longer push-zoom. The press squash and jelly replace both.
* Dropdown lists no longer slide out of a clipped box, and no longer have a grey drop shadow behind them. They pop out with the jelly and cast the glass's soft shadow instead.

## v1.2.2

### 🧩 New Features

#### 🎨 Skins Menu

The skins tab has been rebuilt with graphical dropdowns and real sliders, in place of the old left-and-right arrows and fake sliders.

* **Edit player** is now a dropdown, in the same place and with the same layout as the one in the controls tab.
* **Character** is a dropdown next to the portal preview. Each option shows the character's skin with its name underneath, in one option.
  * The character you're playing as is drawn in your colours and hat. Every other character is drawn in the colours and hat that picking it would give you (its `defaultcolors` and `defaulthat` for that player).
  * Every skin stands on the same line just above its name, centred on the character's middle, which is where the game centres it in a course (`6 - smalloffsetX + smallquadcenterX` across its standing frame). Custom characters line up too, however their frames are padded. The big preview on the left is placed the same way.
  * A name that's too long for the box slides along to its end and back, so all of it can be read.
  * If the list is taller than the screen, it scrolls like any other long dropdown.
* **Hat** is a dropdown of only the hat graphics, laid out in a grid 6 wide, so every hat fits on screen at once. The first one, a crossed-out circle, takes your hat off.
  * The standard hat is drawn in your first colourable's colour, like it is on the player.
  * A character that can't wear hats shows "disabled", and the dropdown doesn't open.
* **Colour** is a dropdown of the character's colourables, each one shown with its colour next to its name.
* **Red**, **green** and **blue** are sliders now.
  * Each track shows what the colour would be along it, with the other two channels as they are.
  * The value is shown in the middle of the handle.
  * The full colour is shown to the right of the three sliders.
* **Coop portal 1 color** and **coop portal 2 color** are sliders too. Their tracks are the hue bar, the handle is filled with the portal's colour, and the full colour is shown next to each one.
* The sliders work like the volume slider: drag the handle, or right-click anywhere on one to type a number. Clicking anywhere on a track also jumps the handle there and grabs it. The mouse wheel doesn't move them, so a colour can't change without being saved. Letting go saves the game.
* A character without any colourables doesn't show the colour dropdown or the red, green and blue sliders, and its portal colours are the next rows down for the keyboard, as before.
* Every character's skin is loaded when the menu loads, so the skins tab never stops to load one. A character added later (a downloaded one, for example) loads the first time it's drawn.

**Keyboard**

* The rows are the same as before: tabs, edit player, character, hat, colour, red, green, blue, then the two portal colours.
* Enter opens the selected row's dropdown. Up and Down move through an open list, Enter picks, and Escape closes it.
* In the hat grid, Left and Right move along a row and Up and Down move along a column. Both wrap around.
* Left and Right still change the player, character, hat and colourable without opening anything. A character is now picked straight away. Before, it was only applied once you left the row.
* Holding Left or Right (or A and D) on a colour or portal row still changes it smoothly, and the slider follows it.
* While a skins dropdown is open, the other keys don't change what's under it.

#### 🎚️ Slider Animations

* Every slider's handle border now fades between dim and bright, easing in and out like a dropdown's border, when it's hovered, dragged, typed into or selected with the keyboard. Before, it switched instantly. This covers all sliders: the volume slider, the Course Maker's sliders, the skins sliders and the scrollbars of long dropdowns.
* Scrollbars now light up when they're selected with the keyboard too, the same as horizontal sliders.
* In the skins tab, the red, green and blue sliders glide over to their new values when you switch to another player, character or colourable. The portal sliders glide when you switch to another player, since their colours belong to the player. Each glide takes 0.25 seconds and eases out (`ease_out_quad`), and the handle shows the value it's heading to.
* Holding a key on a colour row and dragging a handle stay instant. Grabbing a handle while it's gliding stops the glide.
* Everything showing those colours glides with the handles: the red, green and blue tracks, the full colour to the right of them, the colour square in the colour dropdown, and each portal slider's handle and colour. Before, the handles glided but the colours jumped straight to the new ones.

#### 📑 Tab Animations

* Switching tabs in the options menu and the Mappack Creator now slides the old tab out and the new one in, instead of swapping them instantly. Moving to a tab further right slides the pages left, and moving back slides them right. Each slide takes 0.25 seconds and eases in and out (`ease_in_out_quad`).
* The pages are cut to the menu's dark box while they slide, so they never spill over the course behind it.
* The tab names, the line under the Mappack Creator's tabs and its **Back** button stay where they are.
* Nothing on either tab can be clicked, typed into or hovered until the slide ends. Pressing Left or Right again, or clicking another Mappack Creator tab, starts a new slide straight away.
* The controls tab's keybind pages are cut to the options box the same way, and follow the tab while it slides.
* The mappack menu's pages (**Local**, **DLC**, **Daily Challenge** and **Minigames**) slide the same way. Before, they crept towards the new page, the panel right of each list popped in and out, and they overlapped each other on the way. Now the old page slides out while the new one slides in, and each of the page's two areas slides inside its own box: the list (or the daily challenge) in the list's box, and the panel right of it in the panel's box. Nothing from one area shows up in the other, and nothing is left behind or disappears when the slide ends. The slide starts on its first frame on screen, so opening **DLC** still slides even when the game stops for a moment to download its list. Left and Right keep going the same way when they wrap around from one end to the other, and clicking a tab slides towards it.

#### 🎮 Joysticks

**Any input on any control**

* A controller's buttons, hats and sticks can now be bound to any control. Before, run, jump, reload, use, the portals and pause only took buttons, and the aim controls only took sticks. The "you can only set buttons/axes for this" messages are gone, apart from one case: a keyboard key still can't be bound to aim, since a key has no direction to aim with.
* A stick or hat bound to a button control acts like a button: it presses the control once when it goes past the deadzone (or the hat turns that way), and releases it when it comes back. This works everywhere a controller button does: in courses, the pause menu, the menus and the level screens.
* A button bound to aim aims right or down while it's held, as if that stick were pushed all the way. A hat aims the way it was pushed when it was bound.

**Joystick deadzone**

* A new **Joy deadzone** slider in the misc. tab, right above **Scale**, sets how far a stick has to move before it counts. **Scale** and **Letterbox** moved up to make room, and everything from **Shader1** down stays where it was.
  * At **0%**, any movement off the centre counts.
  * At **100%**, only a stick pushed all the way counts.
  * Anything in between counts once the stick is further from the centre than that.
* It works like the volume slider: drag it, click the track, right-click to type a value, or use Left and Right on its row to change it in steps of 5%. Letting go saves the game.
* Setting it below 10% shows a red notice warning that sticks may drift and press things by themselves. The notice is in English whatever the language, like the game's other notices. Changing it again while the notice is up keeps that notice on screen instead of adding another.
* It's saved as `joydeadzone` in `options.txt`, straight after `scale`. It starts at 25%, the same as before, and **Reset All Settings** puts it back there.
* It covers every stick input: moving, button controls on a stick, and aiming. For aiming, the deadzone is measured by how far the stick is from its centre in any direction, instead of on each axis separately.
* Binding a stick in the controls tab still needs a quarter of a push (`joystickbinddeadzone` in `variables.lua`), so a stick that drifts a little can't bind itself when the deadzone is low.

#### 🎞️ Animation Curves

Animations no longer pick a random motion curve each time they start. Every animation now eases in and out quadratically (`ease_in_out_quad` in `main.lua`), so the same animation always moves the same way.

* This covers the GUI (buttons, checkboxes, dropdowns, slider borders and text cursors), the pause menu and its prompts, the language menu, the editor panels, the world selection cursor, transitions, splitscreen viewports and their death fades, the camera interpolation, the minigames' revive prompt, and the options menu and Mappack Creator tab slides.
* A slider that moves to a new value by itself, without the mouse, eases out (`ease_out_quad`) whichever way it goes: Left and Right on the volume and joystick deadzone sliders, and the skins sliders gliding to another player's colours. Before, going left eased in and going right eased out.
* Only the intro's scaling still uses a random motion curve (`random_motion_curve`).

#### 🔽 Dropdown Animations

* When a dropdown's option changes without the mouse (Left and Right on its row, a controller, picking from the open list with the keyboard, or something else changing it), the new option slides into the header sideways and pushes the old one out, easing out (`ease_out_quad`). It comes in from the right when it's further down the list, and from the left when it's further up. Going past either end of the list keeps going the same way.
* Picking an option with the mouse still changes it straight away.
* An open dropdown (or one still animating closed) is always drawn above the rest of the game, so it stays on top of menus, the editor and course content. The FPS, battery, time and other overlay elements still draw above it.

#### 🧱 GUI

For anyone building menus with the GUI:

* Dropdowns can be graphical. `dropdown:setentrydrawing(drawfunc, rowheight, columns)` makes a dropdown draw its own entries with `drawfunc(self, i, x, y, w, h, highlighted, header)`, gives it taller rows (`rowheight`, 10 by default), and lays the list out in a grid (`columns`, 1 by default). The header is a row tall plus a pixel. Opening, closing, scrolling, hovering, clicking and the keyboard all work with them.
* `dropdown:setentries(entries, var)` changes a dropdown's entries and works its layout out again.
* Horizontal sliders have a few new options:
  * `drawtrack(self, x, y, w, h, radius)` paints the track instead of the plain background colour.
  * `centerdisplay` puts the shown value in the middle of the handle.
  * `trackclick` makes a click on the track jump the handle there and grab it.
* `loadcustomplayergraphics(name)` loads a character's images and quads without picking it. `setcustomplayer` uses it too.

### 🐛 Bug Fixes

* A character's quads are now only built once. `setcustomplayer` checked a `quads` flag that was never set, so it rebuilt every quad of the character each time it ran.
* In a dropdown list too long for the screen, the entry under the mouse is now the one drawn there. Before, the mouse was a pixel off at the line between two entries.
* Switching to a player whose character has fewer colourables than the one you were editing no longer leaves the colour row pointing at a colourable that doesn't exist.
* A character whose `colorables` list is empty is no longer treated as having colourables.

### 🚨 Major Bug Fixes

* Pause bound to a controller button now pauses and unpauses the game. Pressing it acted like pressing Escape, but the game only paused if Escape itself was a pause bind. Once pause was bound to a controller button instead, Escape wasn't, so the press did nothing. The controller's pause button is now always treated as a pause press, and it still backs out of the quit prompts like Escape does.

### ✨ Improvements

* Pressing Right on **Controls** in the pause menu no longer opens the controls. Enter (or clicking it) still does.
* `getproperwindowsize` now measures what the game is drawn on, instead of working it out from `width`, `height` and `scale`: the game's own canvas when the window is resizable (it's stretched to the window afterwards), otherwise the window itself. Prompts, the controls popup and the fades that use it line up with the real window when it isn't the size those variables say, like in fullscreen without the resizable scale.
* `getCanvasSize` (how much the game's canvas is scaled to fit the window) now measures the canvas and the window too. Before, it always used `400*scale` by `224*scale` and the `winwidth` and `winheight` variables, since the canvas's real size was read into variables that were thrown away straight after. Without a resizable window it returns 1, since nothing is scaled.
* Escape now closes an open dropdown first in every options tab, instead of leaving the options menu with the dropdown still open.
* Sliders that show their value in the middle of the handle (like the skins tab's red, green and blue) now keep it in the middle while you type a value after right-clicking. Before, the text jumped to the left edge of the handle. The text glides along with the typing cursor as it grows or shrinks.
* The controls tab's **F6** note now sits in a box on the right of the options menu, centred halfway down the screen, where the DLC tips are in the mappack menu. Before, it was squeezed in at the top of the screen. Its lines wrap to fit the box, and it fades in and out when you switch to or from the controls tab.

#### 🔤 Font Renderer

* The red, green and blue sliders now show what the text colour would be along each track, with the other two channels as they are, the same as the skins tab's sliders. Before, each track was a flat dark red, green or blue. The tracks update live as you move any of the three sliders or press **HUD Colour**.

### ❌ Removals

* The skins tab's `{` and `}` arrows and the hue bar markers are gone, replaced by the dropdowns and sliders. `huebarmarkerimg` is still loaded, but the menu no longer draws it.

## v1.2.1

### 🧩 New Features

#### 👾 Size Change Handling

A new custom enemy property, `donotpassupdatewhensizechange`. Set it to `true` in the enemy's JSON file, and the enemy keeps `updatewhensizechange` to itself instead of passing it on.

```json
"donotpassupdatewhensizechange": true
```

* Normally, an enemy with `updatewhensizechange` set to `true` passes it on to the enemies it spawns (`spawnsenemy` or `spawnchildren`) and the enemies it transforms into.
* With `donotpassupdatewhensizechange`, those enemies don't get it. They only keep updating during a size change if their own JSON has `updatewhensizechange`.

#### 🛹 Inertia Physics

A new nitpick, `inertiaphysics`. When you jump or fall off something that's moving, you keep its speed, the same way you would in real life. **Generate Nitpicks File** adds it to an existing file.

* It works on everything that carries the player: moving platforms, objects on tracks, custom enemies with `platform`, Big Moles, Shy Guys, seesaws and snake blocks.
* Seesaws and snake blocks only carry you up and down, so they only pass on their vertical speed.
* **Getting on:** If you land on a moving object while you still have speed from another one, your speed becomes relative to the new object, so you don't slide off it. Landing on it from the ground or a tile keeps your speed like normal.
* **Riding:** The game keeps track of the object's speed every frame while you're on it.
* **Getting off:** The object's horizontal speed is added to yours. If it was going up, its upward speed is added too: jumping adds it to your jump, and falling off gives you whichever of the two is faster upwards, so objects that already push you up don't push you twice.
* Landing on solid ground (or anything that isn't moving) makes it count as your new starting point, so your speed goes back to normal.
* Pipes, cutscenes, dying and sideways gravity drop the object without flinging you anywhere.
* Only players are affected. Enemies and items ride objects the same as before.

### 🐛 Bug Fixes

* Fixed a crash whenever a custom background was drawn. The check for a background that doesn't scroll sideways compared the scroll factor against `scrollfactormax`, which doesn't exist.
* Custom backgrounds now stop scrolling sideways at the highest scroll factor, the same way they already did up and down.
* Players can't die while the screen fades out for the next course, or for an animation's `loadlevel` or `loadlevelinstant` action. Before, falling into a pit or touching an enemy during the fade could kill you after you'd already finished.
* Moving up through a top-only object from below no longer sticks you onto its top when you aren't holding jump. Letting go of jump ends the jump while you're still going up, and moving objects only skipped players who were still jumping, so your feet got pulled onto the top as soon as they reached it. Now you carry on up and only land on it when you come back down. This covers moving platforms, objects on tracks, custom enemies with `platform`, seesaws and donut blocks.
* Standing on a rising custom enemy with `platform` no longer shows the running frames when you should be skidding. The game used to think you were falling, since the enemy was moving up from under you.
* Going from big to bunny (with a Carrot) or from bunny to big now flashes between the two looks, like every other big-to-big change. Bunny Mario uses the big sprite with the ears drawn on top, and the ears only checked your real power-up, not the look the animation was showing. Both looks were the same big sprite, so nothing flashed and the ears just popped in or out. Now the ears follow the look that's on screen, with `modernsizechangeanimation` and with `dontfreezeonsizechange`. A custom power-up with bunny ears only shows them on the frames that show its own look.

### ✨ Improvements

#### 🍩 Donut Blocks

* A donut block now falls after `donutfalltime` seconds (1 by default, in `variables.lua`) instead of half a second.
* The shake is now a smooth sine wave instead of a zigzag. Each shake lasts 1/`donutoffsetspeed` seconds (`donutoffsetspeed` is 8 by default, in `variables.lua`).

#### 🧊 Icicles

* When a player below is within `icicleshakedist` tiles of an icicle sideways (5 by default), it shakes by tilting back and forth. The tilt follows a sine wave that's 1/`donutoffsetspeed` seconds long and goes up to `icicleshakeangle` degrees each way (18 by default). It doesn't move sideways.
* It stops shaking if every player moves out of range.
* When a player below gets within `iciclefalldist` tiles (2 by default), it stops shaking and holds still for half a second (`goombadeathtime`), then falls. Before, small icicles fell straight away once a player was within 3 tiles, and big ones shook sideways for 0.8 seconds once a player was within 2.
* This works for small and big icicles. Big icicles that are set not to fall don't shake either.
* Hitting a big icicle from below starts the same half-second wait.

#### 🗿 Thwomps

* After a Thwomp pounds and goes back, it waits `thwomprestwait` seconds (0.25 by default, in `variables.lua`) before it can attack again. Before, it was half a second. The wait starts once it's stopped: when it gets back to its spawn, or when it hits a ceiling (or a wall for sideways Thwomps) with **return to spawn** off.
* It keeps the same sprite while it waits, and doesn't look at players until the wait is over.
* A left-facing Thwomp only notices a player whose x minus their width is less than its own x minus its width. Downward and right-facing Thwomps still only notice players below them or to their right.

#### 🐹 Monty Moles

* A mole that jumps out of the ground now keeps its jump sprite until it lands. It only starts its walking animation and chasing the player once it's back on the ground. Before, it switched to walking and started chasing while still in the air.

#### ⛓️ Chain Chomps

Chain Chomps now attack like in Super Mario Maker 2.

* Once it spots a player, it stops and waits 1 second before lunging, instead of under half a second. The wait is set by `chainchompattackwait` in `variables.lua`.
* While it waits, it keeps chomping like normal instead of freezing on one frame.
* As soon as the wait starts, it points straight at the player and locks on. It doesn't turn while it waits, and it lunges the way it locked on, even if the player has moved.
* It stays pointed that way until it starts heading back, then turns back upright.
* It never lunges downward. If the player is even a little below it, it lunges straight sideways instead.
* Chain Chomps no longer pass through walls or ceilings. A lunge that hits one stops there (this doesn't count as a try at breaking free). Walking or bouncing into a wall turns them around, and a free Chain Chomp bumps its head on ceilings instead of going through.
* While it's attacking, it chomps twice as fast.
* A try at breaking free now counts when the chain actually stops a lunge, not when the lunge starts. As soon as that count reaches `chainchompfreecount`, the stake gives way: the Chain Chomp keeps going the way it lunged, with its broken chain trailing behind it.
* The links follow it like a Wiggler's body: each one traces the exact path the Chain Chomp took, a set distance behind the one in front. The spacing is `chainchompfreelinkdist` (6/16 of a tile by default). A Chain Chomp that comes out free (from a pipe, for example) trails a chain too.
* A free Chain Chomp keeps bouncing along the ground instead of dropping through it after a few bounces, and always faces the way it's going.

#### 🎬 Animations

Mappack animations now stop completely while the game is paused or frozen for a size change.

* Nothing in an animation runs, waits or counts time while the pause menu is open or the game is frozen.
* Pressing a button while paused or frozen doesn't trigger anything, and neither does letting go of it afterwards.
* A button release only triggers if its press did. Holding a button from before the course started and letting go no longer sets off a release on its own.
* Letting go of a button while paused or frozen triggers once the game carries on, as long as the button is still up by then.
* Landing and getting hurt don't trigger animations while the game is frozen.

## v1.2.0

### 🧩 New Features

#### 🧰 Utils

A new **Utils** option on the title screen, under **Options**. It opens a hub with three tools: the **Character Formatter**, the **Font Renderer** and the **Mappack Creator**, plus **Back**.

* The title screen items are now 12 pixels apart instead of 16, so **Utils** ends where **Options** used to and nothing moves off the screen. **1 Player Game** stays where it was.
* Move through the hub with Up and Down (or W and S) and pick a tool with Enter or Space, or use the mouse. The bottom of the hub explains the selected tool.
* Escape goes back a page, and from the hub it goes back to the title screen, with **Utils** still selected. Escape closes an open dropdown first.
* Every tool page has a **Back** button in the bottom right corner. While a tool is still working, Back and Escape wait, and a notice says "wait until it's finished!".
* The tools do their work in the background, a little every frame, so the game never freezes while they run. Progress bars show how far along they are.
* While Utils is open, it gets every click and key press first, so nothing else in the game can take them. F keys and Alt+Enter (fullscreen) still go to the game.
* If something in Utils breaks, the game doesn't crash. The panel shows the error instead, and it's saved to `alesans_entities/crashes/utils_error.txt`. Escape or Enter goes back to the title screen.
* Every bit of text in Utils is translated into every language the game has.

#### 🎨 Character Formatter

Splits a character's animation sheets into the colour layers the game uses for colourable characters.

* Pick a character from the dropdown. It lists every folder in `alesans_entities/characters` that has a `config.json`.
* The page shows the character's colours from the `colors` list in `config.json` as swatches, and every sheet it will split. A sheet is any `.png` whose name ends in `animations`, like `animations.png` or `biganimations.png`.
* **Format** copies the character to a new folder, `<name>_formatted`, and splits every sheet there:
  * Every fully opaque pixel that matches colour N of the list goes into layer N (`animations1.png`, `animations2.png` and so on), drawn in white.
  * Every other pixel goes into layer 0 (`animations0.png`) with its own colour.
* Layers the character already has, made by hand, are kept as they are and aren't written over.
* When it's done, the page says how many layers it wrote. Restart the game to play as the formatted character.
* **Open Folder** opens `alesans_entities/characters`.
* **Format** can't be pressed while the character has no colours or no sheets. A `config.json` without a `colors` list, or with a colour that isn't three numbers, shows what's wrong in red.

#### 🔤 Font Renderer

Renders text with the current mappack's font to a `.png`, for thumbnails, title cards and the like. The font in use is shown in the top right corner.

* Type in the text box. It shows 6 lines, holds up to 2,000 characters and scrolls both ways. Enter makes a new line.
* The text box works like a normal one: the arrow keys, Home and End move the cursor, Backspace and Delete remove characters, the mouse wheel scrolls, and clicking moves the cursor there.
* **Ctrl+V** pastes, **Ctrl+C** copies all the text, and **Ctrl+X** cuts all of it.
* Characters the font doesn't have show up as a red `?` in the text box, so you know they won't be in the render.
* **All caps** draws the text the same way the game does with its capitals font. It's on by default.
* **Outline** adds the font's black outline.
* **Align** lines up lines of different lengths to the left, centre or right.
* Three red, green and blue sliders set the text colour, with a swatch next to them. They start on the mappack's HUD colour and outline. **HUD Colour** goes back to them.
* The render updates as you type and shows up under the sliders on the game's sky colour, so the outline can be seen, with its size in pixels.
* **Save PNG** saves the render to `renders/text <date> <time>.png` in the save folder.
* **Copy Image** puts the render on the clipboard, with its transparency where the system allows it. It uses PowerShell on Windows, `osascript` on macOS and `xclip` on Linux. If that doesn't work, the image is saved to `renders/clipboard.png` instead and a notice says so.

#### 🗺️ Mappack Creator

Makes a new mappack filled with blank courses and subzones. Its options and project files match the Python Mappack Creator, so projects work in both.

The creator has six tabs: **General**, **Worlds**, **HUD**, **Text**, **Course** and **Create**. Click a tab, or use Left and Right (or A and D) when you aren't typing.

**General**

* **Name** (the folder name), **Display name** (up to 17 characters), **Author** (up to 13) and **Description** (up to 51, over three lines).
* **Lives**, from 0 to 9999. 0 shows "infinite lives!".
* **Physics:** Mari0, SMB, Mari0-SMB2J, SMB2J, Mari0-Maker, Mario Maker or Portal.
* **Camera:** Default, Centered or Forward Only.
* **Icon:** Drop an image onto the window to use it as the icon. It's kept as it is. Right-click the icon frame or press **Clear** to remove it.
* Lives and the course time limit use steppers like the editor's time limit: hold an arrow to keep counting, or click the number to type one.

**Worlds**

* **Drop shadow** (with a warning that it reduces performance), **Real time**, **Continue subzone music**, **No hurry music** and **No coin limit**.
* **World count** (1 to 999), **Courses per world** (1 to 99) and **Subzones per course** (1 to 13) are sliders. **Do not create subzones** hides the last one.
* The number of files to create is shown at the bottom. Its colour fades from grey through orange to dark red as it gets bigger.

**HUD**

* **Player name**, or **Use character name for player name**.
* **HUD colour**, from 14 colours, each one shown in its own colour.
* **Use letters for worlds above 9**, **Visible HUD**, **Outlined HUD**, **Simple HUD** and **Allow cheats**. Simple HUD always uses the character's name.
* **Hide HUD collectables**, with a checkbox for each of the 10 collectables.

**Text**

* The two ending lines and their colour, Toad's three lines and Peach's five lines.

**Course**

* The defaults for every new course: **Time limit** (0 to 9999, in steps of 10; 0 shows "infinite time!"), **Portal gun** (Normal, None, 1 Only, 2 Only or Gel), and the background and foreground scroll factors (0 to 9, in steps of 0.1).

**Create**

* Before anything is made, the creator checks the values and lists anything wrong in red. The **Create** tab's name turns red while something is wrong. A mappack can't be made if:
  * The name is empty, has `/ \ : * ? " < > |` in it, or is already a folder in the mappack folder.
  * The display name, author or description is too long, or the display name is empty and the name is longer than 17 characters.
* Large mappacks only get a warning. From 1,000, 10,000, 100,000 and 1,000,000 files, it says the mappack will take some time, a lot of time, a very long time or a ridiculously long time to make. These limits are `MAPPACKCREATOR_FILEWARNING` and the others at the top of `utilsmenu.lua`.
* **Create Mappack** writes the mappack to the mappack folder with a progress bar:
  * `settings.txt`, `text.txt` and `icon.png`.
  * The `animated`, `animations`, `backgrounds`, `custom`, `enemies`, `music` and `sounds` folders.
  * A blank 25x15 course for every course and subzone (`1-1.txt`, `1-1_1.txt` and so on), with sky and two rows of ground.
* If making the mappack fails, the half-made folder is removed.
* **Delete Mappack** deletes the mappack with the current name. Click it twice within 3 seconds to confirm. It only deletes mappacks the creator made, and only in the save folder.
* **Prevent deletion from the mappack creator** (on by default) stops **Delete Mappack** from deleting the mappack later. Mappacks made since the game started can always be deleted.
* **Save Project** saves every setting, including the icon, to `alesans_entities/mappackprojects` as `.mpckproj`, `.json` or `.cfg`.
* **Load Project** loads a project picked from the dropdown. Dropping a project file onto the window loads it too.
* **Reset Properties** puts everything back to default. Click it twice within 3 seconds to confirm.
* Text is lowercased when a project is loaded, since the game's text boxes don't show capitals properly.

### ✨ Improvements

#### 🎚️ Sliders

* Right-click anywhere on a slider, not just its handle, to type a number. Enter sets it, and Escape or clicking somewhere else cancels.
* Typing works on every slider now, not only the ones with a fixed range. The box starts with the slider's current value, and a typed number goes to the closest place on the slider that shows it, even when the slider's scale isn't straight.
* A typed value counts the same as letting go of the slider, so anything that happens on release happens then too.
* The typing cursor fades in and out with a random motion curve and glides between characters, the same as in text boxes.
* Slider tracks are now rounded to match their handles.
* While you're typing a value, the keys you press go to the slider and nothing else.

#### 🛠️ Course Maker

* Typing a value into the autoscroll speed slider uses the real speed, and typing into the scroll factor sliders uses the scroll factor shown on them, instead of the slider's position.
* Changing the autoscroll speed or a scroll factor now counts as an unsaved change to the course.

#### 🌐 Languages

* Spanish, Esperanto, Portuguese, Russian and Turkish now have translations for the Course Maker's **Cont. music**, **No low time** and **No coin cap** settings.

## v1.1.1

### 🧩 New Features

#### 🥊 Rival Rumble Royale

A four-player battle minigame inspired by the battle mode of Super Mario 4 Jugadores. Grab power-ups from the ? blocks and knock everyone else out. The last one standing wins.

**Players and settings**

* Four players battle in every round. Any players that aren't human are bots.
* **How many players are human?:** 1 (P2 to P4 are bots), 2 (P3 and P4 are bots), 3 (P4 is a bot) or 4 (no bots).
* **Bot difficulty:** 25 levels, from Complete Noob to THE UNDEFEATABLE, with Skilled as the default (see **Bot Difficulty** below). The dropdown colours them from green for the weakest to dark red for the strongest.
* **Battle theme:** Overworld, Underground, Castle, Portal or Night Overworld (the Overworld with a grey palette and a black sky).
* **Battle music:** Overworld, Underground, Castle, or any custom song (see **Custom Music** below). Long names are shortened in the closed dropdown, and the list opens wide enough to show them in full.
* **Bot Splitscreen:** On by default. Gives the bots their own viewports as well, so you can watch them. When it's off, only the human players get a viewport.
* **Starting lives:** A slider from 5 to 100, 10 by default.
* **Timer:** A checkbox with a slider from 100 to 1000 seconds, in steps of 10. The slider only works while the box is ticked.
* Split screen is always on, whatever the `splitscreenmultiplayer` nitpick is set to. With one viewport, it fills the whole screen.
* The battle uses the game's own physics instead of the Super Mario Maker physics the other minigames use.

**Starting a battle**

* P1 spawns at the top left of the arena, P2 at the top right, P3 at the bottom left and P4 at the bottom right.
* A countdown in real time shows **3**, **2** and **1** (one second each, with the new `countdownbeep.ogg`), then **go!** (with the new `countdowngo.ogg`). Nobody can move before **go!**, and the music only starts then.

**Arenas**

* Every battle gets a new arena in its theme's style, 40 tiles wide and 30 tiles high, with the camera scrolling up and down. Both halves of the arena mirror each other, so it's fair.
* The Overworld has pipes, hills, bushes, trees and clouds. The Underground has a brick ceiling and pipes. The Castle has lava pits. The Portal test chamber has a pillar in the middle.
* Platforms are stacked up to near the top of the arena, each one 3 or 4 tiles above the last. The rare block sits over the highest platform in the middle.
* Every arena is checked before the battle starts: every spawn has ground under it, every ? block can be hit from below, there is a route to every spawn and block (the same routes the bots use), and every ? block has at least 3 empty tiles above it. With a platform any closer, a bot jumping from on top of the block could get pushed into the tiles and through the wall. If 40 arenas in a row fail the check, the theme's fixed arena is used instead.

**? Blocks**

* When a ? block is ready, a roulette of its items is drawn on the block, changing every 0.2 seconds. It's drawn behind everything else.
* When a block is on cooldown, it shows the seconds left. It can still be bumped, but nothing comes out.
* When the cooldown ends, the roulette starts over from the block's first item, on the block's own clock, so blocks that become ready at different times don't cycle in step. With `removecooldowns`, it starts over straight after every hit.
* **Spawn blocks:** One sits 3 tiles above each spawn. 10-second cooldown. Fire Flower, Hammer Suit or Boomerang Flower.
* **? blocks:** 15-second cooldown. Super Leaf, Tanooki Suit or Superball Flower.
* **Rare block:** 30-second cooldown. Blue Shell, Super Star or Cape Feather.

**Power-ups and getting hurt**

* Power-ups apply instantly, without the grow or shrink animation. Getting a power-up while small gives you that power-up straight away, not just Super form.
* Getting a power-up, respawning or taking damage gives you 1 second of invincibility. The blinking animation starts at 2.2.
* Hits always damage instead of killing outright, under any physics. A powered-up player drops to Super form, a Super player drops to small, and a small player dies.
* Fireballs, superballs, hammers, boomerangs and tails hurt every player except the one who threw them.
* A player with a Super Star, or in a Blue Shell at full speed, hurts anyone who touches them and can be hurt. Two Blue Shells that meet bounce off each other.
* A Tanooki Suit player in statue mode can't be hurt, and hurts anyone who touches them.
* Any player can stomp on another player's head and bounce off it, like bouncing off an enemy. The player underneath only takes damage when they can be hurt. The player on top never gets hurt by the stomp, even when landing on a Super Star or a fast Blue Shell. After a stomp, those two players can't hurt each other by touching for 0.25 seconds.
* Bots also follow the `infinitefireballs` nitpick. Without it, they only press fire when a shot can actually come out. With it, they shoot faster, but never more than about as fast as someone can mash the button.

**Lives, knockouts and winning**

* A player who loses their last life is out. Once their death animation is over, their viewport is removed, and the other viewports slide and resize into the new layout with the same random motion curves as the pause menu. The last viewport is never removed: if its player is out, it stays on that player and fades out, without switching to spectate anyone else.
* A knockout counts for the player who hit you, if you die within 4 seconds of their hit (falling into a pit, for example). The HUD shows every player's lives and knockouts, and marks the bots with "CPU".
* A human player who is out can type the Konami code with their own controls to come back with 3 lives (1 in sudden death), once per battle: **Up, Up, Down, Down, Left, Right, Left, Right, Run, Jump**. Their viewport comes back with them.
* When only one player is left, everything freezes for 3 seconds, except the players who are still dying. Sounds that are already playing carry on, but nothing new plays and nothing is stopped. Then the game fades to the results screen, which says "pN wins!" and plays the battle clear theme: `bowserend.ogg`, or the music pack's own one (see **Custom Music** below), with its `-intro` first if it has one. The results screen stays up until the theme ends, and for at least 4 seconds. A battle clear theme longer than 15 seconds gets cut off.
* With less than 5 seconds left, the timer turns into a big number in the middle of the screen, drawn the same way as the countdown at the start, and `countdownbeepsound` plays every time it changes. The timer stops as soon as the battle is over.
* When the timer runs out with more than one player still in, it's **sudden death**:
  * "time up!" shows, then "sudden death!" 1.5 seconds later. Nobody can move in the meantime.
  * After 3 seconds the game fades to a small 25x15 arena in the same theme. It has no ? blocks, so there are no power-ups.
  * Only the players who were still in take part. Each one starts small with 1 life, and everyone's knockouts carry over.
  * After the 3-2-1-go countdown, `lowtimesound` plays, then the fast music. The HUD shows "sudden death" instead of the timer.
  * The last one standing wins, the same way as above.
* If the timer runs out with fewer than two players still in, the player with the most lives left wins (being alive at that moment beats waiting to respawn), then the one with the most knockouts. If it's still a tie, the battle is a draw. Either way, the music stops and the battle clear theme plays in the arena. Once it ends, the game fades to the results screen, which says "pN wins!" or "draw!" and stays up for 4 seconds without a sound.
* When the timer drops below 100, the music stops, `lowtimesound` plays, and the fast version of the battle music takes over as soon as the sound ends (with its `-fastintro` if it has one). The star theme speeds up too. The fast version is `song-fast.ogg` next to a custom song, or one of the built-in `-fast` versions. A song without one gets one made up: the song is time-stretched to 1.25 times its speed at the same pitch. LÖVE can only change a song's playback rate, which moves its pitch with it, so the stretching is done once in the background when the battle starts and is kept for sudden death. With the `classicspeedupfastmusic` nitpick, the song is just played 1.25 times faster instead, which also raises it by just under 4 semitones.
* The score is every human player's knockouts added up. Bots' knockouts don't count (if only bots played, it's the winner's knockouts). It's kept up to date during the battle, so quitting from the pause menu can save it. The victory screen labels it "knockouts".

**Custom Music**

* Custom music goes in `sounds/rivalrumbleroyalemusic` in the game, or in `alesans_entities/rivalrumbleroyalemusic` in the save folder (`%appdata%/mari0` on Windows). The game makes the save folder one the first time the minigames menu lists the music. The minigame's description also explains this, with an example.
* Every `.ogg` file becomes an option in the **Battle music** dropdown. A folder is a music pack, and its songs are listed as "Pack name- Song name", for example "Kirby VRC6 Music- Nightmare".
* `song-intro.ogg` plays once before `song.ogg`.
* `pack.json` is optional and sets the pack's name, its place in the list, the names of its songs, and the pack's own star theme and battle clear theme:

  ```json
  {
      "name": "Kirby VRC6 Music",
      "order": 1,
      "Starman Theme": "kirby star",
      "Battle Clear": "course clear",
      "songs": [
          ["boss", "Boss"],
          ["skybattle", "Battle Across The Sky"]
      ]
  }
  ```

  Packs with an `order` come first (lowest first), and the rest come after them. Packs with the same `order`, or no `order`, are sorted alphabetically by their name in the list. A broken `pack.json` is ignored.
* `"Starman Theme"` names a song of the pack that replaces the star theme while a song from that pack is playing. Its `-intro` works too (`kirby star-intro.ogg`).
* `"Battle Clear"` names a song of the pack that plays when the battle ends, instead of `bowserend.ogg`. Its `-intro` works too.
* Song names in both keys can be written with or without `.ogg`, and the key names don't care about capitals. Neither song shows up in the list.
* If a key is missing, names a file that isn't in the pack, or the pack has no `pack.json`, the pack's `starmusic.ogg` (with `starmusic-intro.ogg`) or `battleclear.ogg` is used instead. If that isn't in the pack either, the built-in star theme or `bowserend.ogg` is used.
* Without `pack.json`, names come from the folder and file names ("my_song.ogg" becomes "My Song").
* `overworld.ogg`, `underground.ogg` or `castle.ogg` placed directly in a music folder replaces the built-in song. Inside a pack folder, they're songs of that pack instead ("My Pack- Overworld"), and the built-in songs stay.
* If a song or pack in the save folder has the same name in the list as one in the game, the save folder's one is used.
* [`RIVALRUMBLEROYALE_README.md`](https://github.com/LukeManiac/mari0-ae-legendary-edition-mod/blob/main/RIVALRUMBLEROYALE_README.md) explains all of this.

Example of what a music folder can hold:

```
rivalrumbleroyalemusic/
├── my_song.ogg
└── my pack/
    ├── pack.json        "Starman Theme": "star", "Battle Clear": "win"
    ├── boss.ogg
    ├── boss-intro.ogg
    ├── star.ogg
    └── win.ogg
```

**Bots**

* Bots find their way around the arena with routes between platforms. They jump gaps (backing up for a run-up when a gap is wide), drop down from platforms, and won't walk off an edge into a pit.
* They go for items and ? blocks, especially when small, and fight whoever is closest. They leave an item or block they can't reach in 6 seconds alone for 10 seconds.
* They jump over projectiles coming at them, run from Super Stars and fast Blue Shells, and jump over Tanooki statues in their way.

**Bot Difficulty**

There are 25 levels. Each one is a little better than the last, and the stats of the levels between the anchors (1, 5, 10, 15, 20, 23 and 25) are blended between them, so there are no big jumps. Up to Skilled, bots get faster and sharper. From Expert up, they start learning tricks, and by the top they're crazy good.

| # | Level | What it's like |
|---|-------|----------------|
| 1 | Complete Noob | Slow to decide, often stands around, barely shoots, never dodges. |
| 2 | Clueless | |
| 3 | Rookie | |
| 4 | Beginner | |
| 5 | Amateur | The old **Easy**. Still stands around sometimes and dodges about one projectile in seven. |
| 6 | Trainee | |
| 7 | Apprentice | |
| 8 | Novice | |
| 9 | Learner | |
| 10 | Skilled | The default, and the old **Normal**. Dodges half the projectiles it sees. |
| 11 | Competent | |
| 12 | Experienced | |
| 13 | Veteran | |
| 14 | Elite | |
| 15 | Expert | The old **Expert**, plus the first tricks: it starts aiming ahead, spotting stomps from above and fighting in the air. |
| 16 | Master | |
| 17 | Grandmaster | |
| 18 | Champion | |
| 19 | Conqueror | |
| 20 | Legend | Stronger than the old **Super Expert**. Almost always dodges stomps, hunts the weakest player, fights instead of looting once powered up. |
| 21 | Mythical | |
| 22 | Immortal | |
| 23 | Godlike | Stronger than the old **Godmode**. Every trick, every time. |
| 24 | Omnipotent | |
| 25 | THE UNDEFEATABLE | Reacts in a few hundredths of a second, sees projectiles from 9 tiles away and shoots from anywhere in the arena. |

What changes as the level goes up:

* **Thinking:** How long a bot takes to make up its mind, from 1.6 seconds down to 0.04.
* **Shooting:** The wait between shots, from 2.5 seconds down to 0.03, and how far away it starts shooting, from 4 tiles to the whole arena.
* **Dodging:** The chance it jumps over a projectile coming at it, from never to always, and how far away it spots one, from 2 tiles to 9.
* **Running away:** How close a Super Star or fast Blue Shell gets before it runs, from 2 tiles to 14.
* **Standing around:** Low levels sometimes stand still for a moment when they make up their minds. It gets rarer after Skilled and stops at Expert.
* **Aiming ahead:** From Expert up, it aims where you're about to be, up to just over half a second ahead.
* **Stomp dodging:** From Expert up, it can step out from under someone coming down on its head. A Legend almost always does, and from Godlike up it always does, spotting the stomp from further up.
* **Focus:** From Expert up, it can pick the weakest target it can hurt (small, nearly out of lives, not blinking) instead of the closest one. It also leaves items that someone else will clearly reach first, and once it's powered up, it only bothers with the rare block.
* **Aggression:** From Expert up, once it's powered up and someone is close by, it can fight them instead of going off for items and ? blocks. At the top, it always does.
* **Fighting in the air:** From Expert up, it can hop up to shoot someone standing a little above it, shoot down at someone below, shoot while jumping, and jump at someone who's in the air too.
* **Boldness:** From Expert up, it can stay put instead of running from a Super Star or fast Blue Shell while it's still blinking after a hit, since nothing can hurt it then. From Legend up, it always does.
* **Greed:** Godlike, Omnipotent and THE UNDEFEATABLE go for ? blocks most of the time (80%, 85% and 90%) when they aren't busy fighting. The rest pick how greedy they are at random.

All bots stick with the item, ? block or player they're going for unless another one is clearly closer, so they don't flip between two.

**Other**

* The minigame's graphic shows Mario, Luigi, Toad and Toadette, with Mario and Luigi wearing the standard hat.
* Jumping on the first frame after **go!** now shows the jump pose instead of the falling pose.

#### ⚙️ Minigame Nitpicks

* `removecooldowns`: The ? blocks in Rival Rumble Royale have no cooldown. Every hit gives an item, and the block shows its roulette again straight away. **Generate Nitpicks File** adds it to an existing file.
* `classicspeedupfastmusic`: In Rival Rumble Royale, a song without a fast version gets its made-up fast version the old way: it's played 1.25 times faster, which also raises it by just under 4 semitones, instead of being time-stretched to keep its pitch. **Generate Nitpicks File** adds it to an existing file.

#### 🎮 Minigames

* Minigame settings can now be sliders, or a checkbox with a slider next to it that only works while the box is ticked. Right-click a slider to type a number.
* Dropdown entries can now come from a function, so a list can depend on files. Entries are shown in lowercase because the old font draws some capitals as symbols.
* Wide dropdowns shorten long entries while closed (the pack name is shortened first), then open to the left, wide enough to show the full names.
* A minigame can now have up to four players, keep the game's own physics instead of Super Mario Maker physics, and set its own victory sound, headline and score label.
* A minigame can keep some things moving while the game is frozen at the end (like players who are still dying), and can undo its changes when it returns to the menu.
* A minigame can now draw right after the tiles, behind every object.
* A minigame can play its own jingle in the game and then show a silent results screen for a set number of seconds (`resultsilent`).
* A minigame can end with a silent freeze: the game stands still, sounds that are already playing carry on, and no new sounds play until the results screen.
* A minigame can play its own music on the results screen (`resultmusic`), and the screen stays up for as long as the minigame says.
* Quitting a minigame from the pause menu, to the menu or to the desktop, now asks "save highscore?" once you confirm. **Yes** saves your score and then quits, **No** quits without saving it, and **Cancel** closes both prompts and takes you back to the pause menu. Escape takes you back to the quit prompt. With a score of 0 there's nothing to save, so the game quits straight away without asking.
* Scores of 0 are never saved. They're also removed from `alesans_entities/minigame_data.json` whenever it's read, and the file is rewritten without them.
* Words in a minigame's description that are longer than a line (like a long folder name) are now split over several lines, so they don't run under the scrollbar.

#### 🖥️ Splitscreen

* Minigames can choose which players get a viewport, which player each viewport follows, and extra HUD for each viewport. A single viewport is allowed, and fills the whole screen.

#### 🎵 Music

* `-intro` and `-fast` versions now also work for built-in music names, for example `starmusic-intro`.
* In normal courses, the fast music now starts as soon as the low time sound ends, instead of after a fixed wait of about 3 seconds that only matched the default sound. It also starts while the timer is stopped, in a pipe for example.
* Custom music's fast version can now have its own intro, including a mappack's `music` folder and `music.ogg`/`music1.ogg` files, in `.ogg` or `.mp3`. `song-fastintro.ogg` (or `song-introfast.ogg`) plays once before `song-fast.ogg` when the time runs low, the same way `song-intro.ogg` plays before `song.ogg`. Fast intros don't show up as separate songs in the editor's music list. Stopping the music while an intro is playing now stops the intro too.

#### 🍄 Modern Size Change Animation

A new nitpick, `modernsizechangeanimation`, swaps the classic power-up and power-down animations for Super Mario Maker 2 style ones. The game freezes while it plays, the same as before. **Generate Nitpicks File** adds it to an existing file.

* The animation plays in parts of 1/8 of a second each (`modernsizechangeparttime` in `variables.lua`). Your pose doesn't reset: every part shows the pose you were in, on that part's sprite sheet. Hats scale along with you from the same point, so they stay on your head.
* **Small type to big type** (small to big, tiny to small, small to hammer and so on): the new sprite is squashed and stretched from the bottom of your hitbox, at 0.75, 0.625, 0.875, 0.75 and 1 times its height, and the animation ends after the last one (`modernsizegrowscales`).
* **Big type to small type** (big to small, small to tiny, hammer to small and so on): the old sprite goes through 0.75, 0.875, 0.625, 0.75 and 0.5 times its height from the bottom of your hitbox, then the animation ends on the small sprite (`modernsizeshrinkscales`). Getting hit then gives you the usual blinking.
* **Big type to big type** (big to fire, fire to hammer, hammer to boomerang, fire to big and so on): the new and old sprite sheets and colours take turns: new, old, new, old, and the animation ends as soon as it reaches the last new one (`modernsizesuitparts`). Getting hit as a power-up in Mari0-Maker physics, which drops you to big, plays this too.
* A custom power-up that gives you a fire enemy plays the big-to-big animation into its own colours. If you're already fire and it has no colours of its own, you get the power straight away, without an animation or a freeze.
* Mega Mario, classic huge Mario and characters with health keep their own effects, and minigames keep their instant power-ups.
* The classic after-size-change jump works during the modern animation too. If you press jump in mid-air while a power-up is changing your size, you get a silent jump as soon as the animation ends, the same as with the classic animation. Like the classic shrink animation, getting hit doesn't allow it.
* Jumping while your size is changing no longer changes your sprite. The animation keeps showing the pose you were in, and the jumping pose only shows once the game unfreezes. This works the same with or without `modernsizechangeanimation`.

#### ❄️ Don't Freeze On Size Change

A new nitpick, `dontfreezeonsizechange`, stops power-ups and getting hit from freezing the whole game. Like in SMBX2, only the player whose size is changing stops, in place, while enemies, other players and everything else keep going. **Generate Nitpicks File** adds it to an existing file.

* You become the new size straight away and hang still where you are until the animation ends, then carry on with the speed you had.
* The after-size-change jump still works: press jump in mid-air while a power-up is changing your size, and you jump silently as soon as you're free. Nothing else you press does anything until then.
* It works with both the classic animations and `modernsizechangeanimation`, and each one lasts as long as it does with the freeze.
* Until the animation is over, you're intangible: enemies, items and other players pass through you, and nothing can hurt you. The course itself (tiles, platforms, springs, doors and so on) still counts as solid.
* Getting hit gives you the usual blinking once the animation is over. Blinking you already had carries on through a power-up.
* Ducking carries on straight away, since nothing has to stand up for the animation.
* Leaving Mega Mario after a hit takes you straight to big, with the blinking.

#### 🎥 Camera Smoothing

Two new nitpicks for the camera. Both are just `true` or `false`. **Generate Nitpicks File** adds them to an existing file.

* `camerasmoothing`: The camera still works out where it would normally go, but what you see eases towards that instead of jumping straight there, so it trails slightly behind when it moves. How fast it catches up is `camerasmoothingspeed` in `variables.lua` (8 by default, higher is faster).
* `backwardsmoothing`: Takes how far the smoothed camera trails behind and puts the camera that far ahead instead (the normal position minus the smoothed position's difference from it), so the camera leads in the direction you're moving.
* `backwardsmoothing` only works with `camerasmoothing` on. If it's on without it, a notice tells you to enable `camerasmoothing` when the game starts.
* The smoothed camera never goes past the edges of the course, and splitscreen viewports are smoothed too. The camera is never smoothed in the editor, and anything that moves the camera on its own (loading a map, a camera snap) starts the smoothing over from there.
* Rival Rumble Royale keeps every camera snapped to its player for the whole 3-2-1 countdown, so the battle always opens with the cameras already in place, even when it's restarted from the pause menu. Smoothing takes over at **go!**.

#### 👾 Update When Size Change

A new custom enemy property, `updatewhensizechange`. Set it to `true` in the enemy's JSON file, and the enemy keeps updating and moving while the game is frozen for a power-up or a hit.

```json
"updatewhensizechange": true
```

* Enemies it spawns (`spawnenemy` and `spawnchildren`) and enemies it transforms into keep updating too, even if their own JSON doesn't have it. They pass it on in the same way.
* Everything else stays frozen, but these enemies still collide with it, including the players.
* With `dontfreezeonsizechange`, nothing else freezes, so every enemy keeps updating anyway.

#### 🏃 No Air Speed Cap

A new nitpick, `noairspeedcap`, lifts the classic air speed cap. Normally, if you're moving slower than walking speed in the air, holding run only gets you up to walking speed, and only a run you already had when you jumped carries on at full speed. With `noairspeedcap`, holding run in the air always speeds you up to full running speed, like in Super Mario Maker 2. **Generate Nitpicks File** adds it to an existing file.

#### 🏁 Multiplayer Flagpole

The flagpole now waits for everyone in multiplayer, instead of ending the course for whoever got there first.

* The first player to grab the flagpole hangs on where they grabbed it, and the flag stays at the top. The timer stops, but the music keeps playing.
* The flag animation starts as soon as every player is either on the flagpole or dead. If everyone who hasn't grabbed it dies, it starts straight away.
* If that hasn't happened `flagpolewaittime` seconds after the first grab (5 by default, in `variables.lua`), the flag animation starts anyway. Players who aren't on the flagpole keep playing until the course ends.
* A player who dies respawns at the furthest player, the same as before, and they still respawn after the flag animation has started. If the furthest player has already grabbed the flagpole, they respawn at the checkpoint they reached in that area, or at the start if there isn't one.
* The music stops when the flag animation starts, not when someone grabs the flagpole. The course end sound plays then too.
* Everyone on the flagpole slides down from where they grabbed it and walks to the castle. Every grab gives its own flag points, but the flag shows the first player's score.
* The first player to grab the flagpole runs the course end: the flag coming down, the time bonus, the castle flag and the fireworks. Everyone else just walks off and stops, so the time bonus doesn't count down any faster.
* In single player, the flag animation starts the moment you grab the flagpole, the same as before.

### 🐛 Bug Fixes

* In splitscreen, the player who uses the mouse now aims exactly at the cursor. Before, the aim was worked out as if there were one full screen, so it was off everywhere but the top-left viewport, and more so in viewports that show more of the course.
* In splitscreen, player fireballs, superballs, iceballs, hammers and boomerangs no longer disappear as soon as they leave the shared camera. They now last as long as they're inside the course.
* A player's boomerang now only disappears when it gets back to the player who threw it. Before, it disappeared on contact with any other player, so other players could catch it.
* If the Super Star wears off while the player is a Tanooki statue, they now go back to the statue colours instead of their normal ones.
* When the blinking invincibility ends while the player is a Tanooki statue, they now stay invincible. Before, enemies could hurt a statue once the blinking was over.
* Stomping enemies in a row without landing gives 100, 200, 400, 500, 800, 1000, 2000, 4000, 5000 and 8000 points again, then a 1up for each stomp after that. Before, the nth stomp only gave n points ("+1", "+2"...). Minigames still count stomps that way.
* Changing form now ends any animation the new form doesn't have, and sets the new form's sprite straight away. For example, getting hit during a tail whip ends the whip, and its hitbox stops hitting things. A raccoon flight or a float ends the same way.
* Changing form while ducking now keeps you ducking, like picking up a power-up in Rival Rumble Royale. This works on the ground and in mid-air (a duck jump into a power-up, for example). Power-ups that only flash your colours (a Fire Flower when you're already big, for example) keep the duck the whole time. The classic small-to-big and big-to-small animations still show you standing, then you duck again as soon as they end. Your feet stay in the same place throughout. Before, you only ducked again afterwards if you were on the ground.
* Changing form while you're blinking after a hit now keeps your invincibility timer: once the grow animation ends, the blinking carries on from where it was.
* Finishing a course (at the flagpole, the axe or a levelball) now takes every player off their Lakitu cloud, quietly, so the cloud doesn't follow you through the ending.
* Dropdowns in a minigame's settings no longer disappear when the description above them is long. They used to stay where they were before the panel was scrolled.
* Corner clipping now works next to semisolid tiles. When you hit the corner of a block, the game checks whether the tile beside it is a better fit to bonk. It used to count any tile with collision, so a semisolid next to the block (a treetop, for example) bonked you instead of pushing you past the corner. Now only tiles that are solid from below count: semisolids are skipped unless they're solid on their bottom side (`platformdown`).

### ✨ Improvements

#### ⏸️ Pause Menu

* The options in the pause menu's prompts (quit to menu, quit to desktop and save game) are now listed one under the other instead of side by side, and you move between them with Up and Down (or W and S). The prompt box grows taller to fit them.

#### 🟨 Block Beat Bonanza

* The revive prompt now looks and animates like the pause menu's prompts. It scales in and out with a random motion curve over a dimmed screen, and its options are listed one under the other. Like the pause menu's prompts, it only takes input once it's fully open. You move between the options with Up and Down, and clicking one still works.

#### 🦝 Raccoon and Tanooki

* Landing while at P-speed and still running at full speed keeps P-speed on, with a full P-meter. Before, every landing switched it off. Any flight still ends when you land.
* Running on the ground at full speed keeps P-speed on for as long as you keep running. In the air, the P-meter drains as before.
* Stomping an enemy at P-speed keeps P-speed and refills it: the P-meter goes back to full, and a flight gets its whole flying time back. This works for every enemy, not just custom ones.
* The P-meter now has a maximum: 1.1 seconds of running at full speed fills it, which is where P-speed starts. It's set with `raccoonplanefull` in `variables.lua`.
* Each flap while flying now plays the whole flying animation, all 3 frames, over `raccoonflaptime` (0.3 seconds, in `variables.lua`). It keeps playing even when you start falling. Before, it went back to the first frame as soon as you started falling.
* Pressing jump again while flapping keeps the animation going from the frame it's on, instead of starting it over. It only goes back to the first frame once you stop flapping.
* Raccoon and Tanooki Mario can now fly while riding Yoshi. Run to build up P-speed, jump to take off, then keep pressing jump to flap, the same as without Yoshi. Stomping an enemy at P-speed while on Yoshi keeps P-speed too.

## v1.1.0

### 🧩 New Features

#### 🎮 Minigames

* Added a new **Minigames** tab to the mappack menu, next to the Local, DLC and Daily Challenge tabs.
* Each minigame option is 200x58 and shows a 192x50 graphic from `graphics/minigames/<id>.png`, with the minigame's title and tagline drawn in lowercase over the centre of the graphic.
* The search bar is hidden on the Minigames tab. The minigame's description sits where the search bar was, with its game mode settings (checkboxes and dropdowns) 2 pixels below the text.
* The description and the settings share one box that never takes up more than half of the game height. If they don't fit, the box gets a GUI scrollbar and can also be scrolled with the mouse wheel, one line per notch. Settings that are scrolled out of view can't be clicked, and an open dropdown is always drawn on top.
* Descriptions support line breaks (`\n`).
* The highscores list shows every score, best first, under the description box. It scrolls with the mouse wheel and has its own GUI scrollbar.
* Minigames run inside the normal game, with one player, the daily challenge music, and the built-in graphics and sounds. Mappacks can never override a minigame's assets.
* Every score is saved in `alesans_entities/minigame_data.json`, as `{"Minigame Name": [all scores, oldest first]}`.
* Winning plays `dcwin2sound` with falling confetti. Losing plays `dclosesound`. Once the sound finishes, the game returns to the Minigames tab.
* Endless minigames have no real win, so losing with more than `victoryscore` points (100 by default, set in `minigames.lua`) shows the victory screen instead.
* Getting a new highscore plays `dcwin2sound` instead of `dclosesound`, even when you lose.
* The pause menu in a minigame has **Restart** and **Menu** options, both with fades.
* Each minigame has its own HUD with the score centred at the top of the screen.
* Big scores use short units: K, M, B, T, Qa, Qi, Sx, Sp, Oc, No, then the -illions from Dc to Nog, up to Ce (centillion) and UCe, the largest number Lua can hold. For example, 1,234 shows as 1.23K and a googol shows as 10DTg. The full score is still saved.

#### 👻 Boo Baffler Bash

Find the Boo shown at the top of the screen and click it before the timer runs out.

* You start with 10 seconds. Finding the Boo quickly wins time back: if you find it within the first 3 seconds you get 5 extra seconds, then 4 within 6 seconds, and so on down to 1. The bonus is added in 0.0625-second steps while `scoreringsound` plays.
* A bonus meter under the HUD shows how much time you will win back. It drains as the round goes on and changes colour from green to yellow to red. The same colour is used for the "+N" display beside it and the popup over the found Boo.
* The HUD is one half-transparent box in the middle of the screen, with the score and round on the left, the Boo to find in the middle, and the clock and time left on the right.
* Clicking the wrong Boo shows a red cross on it.
* When you find the right Boo, every other Boo disappears in a poof. The found Boo then leaves with one of 10 random found animations, each starting with its own sound. When time runs out, every Boo on the screen plays one:
  * **Fade:** Grows and fades out (`mushroomappearsound`).
  * **Fall:** Flips over and falls off the screen (`bowserfallsound`).
  * **Poof:** Vanishes in a puff of smoke (`stompbigsound`).
  * **Spin:** Twirls three times, faster and faster, puffs up a little and shrinks to nothing (`raccoonswingsound`).
  * **Rocket:** Crouches down, then blasts off the top of the screen with a smoke trail (`cannonfastsound`).
  * **Squash:** Gets flattened like a pancake, springs back slightly, then fades (`stompsound`).
  * **Melt:** Wobbles and melts down into a puddle of its own colour, which then dries up (`meltsound`).
  * **Shatter:** Turns icy blue and shakes harder and harder, then breaks into four pieces that tumble away (`freezesound`, then `iceblockbreaksound` when it breaks).
  * **Burst:** Puffs up and flashes white, then pops into a ring of spinning sparkles (`magicsound`).
  * **Dash:** Leans back, then zooms off the side of the screen it's facing, leaving afterimages behind (`capeflysound`).
* Found animations are kept in the `BOO_FOUND_ANIMS` table in `minigames.lua`. Each one has a `start` function that plays its sound and an `update` function that runs every frame until the animation is done, and can draw extra effects behind or in front of the Boo. Adding a new entry adds it to the random pick.
* More Boos appear every round, and they move a little faster each round, up to 50% faster.
* Every round uses a random movement type, never the same one twice in a row:
  * **Shy:** Boos near your cursor stop and turn see-through, while the rest sneak towards it.
  * **Circle:** Boos fly around in rings, some spinning each way.
  * **Chain:** Boos follow each other in long lines, like a train.
  * **Wave:** Boos float sideways and bob up and down, wrapping around the sides.
  * **Lanes:** Boos slide along in rows, each row going the opposite way to the one next to it.
  * **Spiral:** Boos spin around the middle of the screen, moving out to the edges and back in.
  * **Flock:** Boos fly together in groups, like a school of fish.
  * **Shuffle:** Boos stay still for a moment, then all zoom and swap places.
  * **Teleport:** Boos vanish in a puff of smoke and pop up somewhere else.
  * **Flee:** Boos run away from your cursor, so you have to trap them against a wall.
  * **Phase:** Boos fade until they are almost invisible, then come back.
  * **Swing:** Boos hang on faint strings and swing like a pendulum wave.
  * **Super Random:** Every Boo does its own random move (drift, wander, zigzag, orbit, bob, dash, teleport, flee, chase, freeze, fade or jitter) and switches to a new one every 3 to 5 seconds.

#### 🐍 Snake Slither Scramble

Steer the snake block around the screen, eat mushrooms to grow longer, and try to fill every empty tile.

* The snake uses the snake block graphics. It only turns when it crosses a tile, and remembers up to two turns in a row, ignoring presses in the same or the opposite direction.
* Mushrooms add 1 point. A ? block appears every 5 to 10 seconds and is worth 2, 3, 5 or 10 points.
* A Starman appears every 15 to 25 seconds. It makes the snake invincible for `mariostarduration` seconds, lets it pass through itself and walls, and plays the star music. A crash only counts again once the head is back on an empty tile. The HUD shows the invincibility time left.
* Crashing plays `blockhitsound` and bumps the head into what it hit, like a bumped block, before the game ends.
* Filling every empty tile wins the game. Losing with more than `victoryscore` points still counts as a victory.
* Scores of 100 or more earn a title, scaled up to the highest possible score.
* **Wall Mode:** The edges of the screen become walls.
* **Slow Mode:** The snake moves at the snake block's speed and uses the green snake block graphic.

#### 🦘 Jumping Juggle Jamboree

You only get one jump. Keep bouncing on the enemies that walk in from the sides, and don't touch the ground.

* You play as player 1 with your own skin, without the portal gun, standing on three hard blocks.
* Every control except jump is locked until you jump. The blocks disappear as soon as you leave them.
* After the jump, jump and run are held for you. Run doesn't trigger custom character animations, and you can always reach `maxrunspeed` in the air.
* Touching the ground ends the game and only plays the death sting.
* 3 to 10 enemies are already on screen when the game starts, and more walk in from the sides every 3 to 5 seconds. Once an enemy is fully on screen, the edges of the map turn it around.
* Each run gets a randomly decorated background with hills, bushes, fences, trees and clouds.
* The physics are always Super Mario Maker.
* **Can Spike Spawn Spikeballs?:** Lets Spikes throw spikeballs.
* **Fast Falling:** Switches the physics to Mari0-Maker for a faster fall.
* **Wind Mode:** None, Occasional (gusts that come and go) or Continuous. Wind blows at speed 4 and eases in and out.

#### 🟨 Block Beat Bonanza

Watch the coloured ? blocks light up in a pattern, then hit them in the same order with the mouse or your movement keys. Every round adds one more beat.

* You start with 5 lives. A wrong hit costs a life and plays the pattern again.
* If you wait 10 seconds without hitting a block, the pattern plays again.
* Every point also goes into a separate revive-check score, and every 10 points there pays for a revive. When you run out of lives with 10 or more, you get a prompt to revive with 3 extra lives. Accepting restarts the music from the beginning, plays `oneupsound`, and uses up 10 points of the revive-check score. Your real score doesn't change.
* The HUD shows your score and lives.

#### ⚙️ Minigame Nitpicks

New nitpicks for the minigames, set in `alesans_entities/nitpicks.json` like the others. **Generate Nitpicks File** adds them to an existing file.

* `orderedmovementtypes`: Boo Baffler Bash uses its movement types in order instead of at random. It starts with Shy, then Circle, Chain, Wave, Lanes, Spiral, Flock, Shuffle, Teleport, Flee, Phase and Swing, then loops back to Shy. Super Random is never used.
* `invinciblesnake`: The snake in Snake Slither Scramble acts as if it always has a Starman, so walls and its own body can't stop it. It doesn't flash or show the invincibility timer. Starmen still work as normal.
* `multiplejumping`: In Jumping Juggle Jamboree, you can jump as many times as you like in mid-air. Every jump, including the first one off the blocks, is a full-height jump, the same height as a jump with a full-speed run-up, and plays the jump sound and animation from the start. Landing on the ground adds 1 point and throws you straight back up with a full-height jump.
* `probabilitypasser`: In Snake Slither Scramble, the ? block and the Starman appear as soon as there isn't one on the screen, without a random wait. There is still only one of each on the screen at a time, and no Starman appears while the snake is invincible.
* `immortalcombometer`: The bonus meter in Boo Baffler Bash always stays full, so every Boo you find wins back the full 5 seconds.

The existing infinite time and infinite lives nitpicks now also work in the minigames:

* `alwaysinfinitetime`: In Boo Baffler Bash, the timer never goes down, so you can take as long as you like to find the Boo. Finding it still adds bonus time.
* `alwaysinfinitelives`: In Jumping Juggle Jamboree, touching the ground no longer ends the game; you just land as if nothing happened. If `multiplejumping` is also on, landing bounces you back up instead. In Block Beat Bonanza, you can always revive when you run out of lives, and reviving doesn't use up any of the revive-check score.

**Disclaimer:** This entire minigames feature was created only with Claude Opus 5.5.

---

# Requirements

| Requirement  | Version |
| ------------ | ------- |
| **Mari0 AE** | v13.2   |
| **LÖVE**     | 11.5 or later (only needed for the `.love` file) |

The `.exe` file does not require LÖVE to be installed separately.

A clean Mari0 AE v13.2 installation is recommended as the base for Legendary Edition.

---

# Installation

Legendary Edition can be installed using either the **.exe** file or the **.love** file. Both are available from the project's **Releases** page.

## Option 1: Using the .exe File

Use this option if you are on Windows and want to run the game without installing LÖVE.

1. Open the repository's **Releases** page.
2. Download the Legendary Edition `.exe` file.
3. Place the `.exe` file in the **same directory as your original [Mari0 AE](https://forum.stabyourself.net/viewtopic.php?t=3636) game folder**.
4. Double-click the `.exe` file to launch the game.

> **Important:** Do **not** place the `.exe` file in the AppData folder (`C:/Users/<YOUR_USERNAME>/AppData/Roaming/mari0`). It must sit next to the original Mari0 AE game folder, not inside the AppData folder.

## Option 2: Using the .love File

Use this option if you already have LÖVE installed, or if you are on macOS or Linux.

1. Install **LÖVE 11.5 or later** from [love2d.org](https://love2d.org/) if you do not already have it.
2. Open the repository's **Releases** page.
3. Download the Legendary Edition `.love` file.
4. Launch the game by either:
   * Double-clicking the `.love` file (if `.love` files are associated with LÖVE on your system), or
   * Dragging the `.love` file onto the LÖVE executable, or
   * Running it from a terminal:

     ```
     love LegendaryEdition.love
     ```

     Replace `LegendaryEdition.love` with the actual name of the file you downloaded.

# Features

## Gameplay

Legendary Edition expands the core Mari0 AE gameplay experience with additional mechanics and systems.

Changes cover areas such as:

* Player movement
* Player physics
* Character abilities
* Portal interactions
* Power-ups
* Projectiles
* Weapons
* Gel
* Enemy interactions
* Collision behaviour
* Camera behaviour
* Water and environmental mechanics
* Moving objects
* Pipes and tubes
* Gameplay objects
* Scoring
* Controller input

---

## Course Maker

Legendary Edition expands the **Course Maker** with additional objects, systems and options.

### Course Maker additions include:

* Additional objects
* Additional gameplay elements
* Expanded object behaviour
* Additional configuration options
* Gameplay system integration
* Visual and audio additions
* Additional environment mechanics
* Tweaks to existing Course Maker systems

The Course Maker continues to build upon Mari0 AE's existing course-building framework.

This allows custom courses to make use of additional gameplay systems introduced by Legendary Edition.

---

## Loading and Presentation

Legendary Edition expands the presentation of the game while different parts of Mari0 AE are being loaded.

The loading experience can include:

* Loading messages
* Loading sounds
* Notifications
* Additional presentation elements
* Shader preparation
* Resource-related messages

These changes provide more information during the loading process and give the game's startup and loading stages additional presentation.

---

# Development Environment

Recommended development environment:

* **Mari0 AE v13.2**
* **LÖVE 11.5**
* A Lua-compatible code editor
* A clean working copy of the project

When making changes, preserve the existing directory structure so that assets and Lua systems remain correctly organised.

---

# Credits

Legendary Edition contains work from many contributors to the Mari0 and Mari0 AE communities.

* **LukeManiac** — Legendary Edition
* **Alesan99** — Mari0 AE / Awesome mod
* **Maurice Guégan** — Original Mari0 and substantial original code/content
* **Fakeuser** — Regular turrets
* **Automatik** — Poison Mushroom help
* **Superjustinbros** — SMB sprites
* **Qcode** — Code and advice
* **Trosh** — Raccoon sprites from SE
* **Galas** — Power-up sprites
* **Bobthelawyer** — Mario hammer physics code
* **KGK64** — Dry Beetle sprites
* **Skysometric** — Animated quad cache code from Mari0 SE Community Edition
* **Oxiriar** and **Toonn** — SMB3 item sprites
* **NH1507** — Toad and Toadette character sprites
* **HansAgain** — Portal sprites, Mario sprites, Banzai Bills and pneumatic tubes
* **Subpixel** — Bowser3, Rotodiscs, Ninji and Splunkin sprites
* **Critfish** — Overgrown portal sprites
* **Britdan** — Testing and miscellaneous GitHub contributions
* **MadNyle** — Propeller sound effect and Mega Mushroom
* **fußmatte** — Character/font work and Esperanto translation
* **HugoBDesigner** — Portuguese-Brazilian translation
* **Los** — Russian translation
* **qixils** — Automatic GitHub workflows and LÖVE 11.4 update
* **WilliamFr0g** and **Kant** — GitHub contributions

See the comments in `main.lua` for the in-source credit notice.

---

# Contributing

Contributions are welcome.

When contributing:

1. Keep changes focused and understandable.
2. Test changes using the supported Mari0 AE v13.2 / LÖVE 11.5 environment.
3. Preserve existing credits and attribution.
4. Document new gameplay features or Course Maker objects where appropriate.
5. Preserve the existing project structure.
6. Keep new assets in the appropriate resource directories.
7. Keep Lua systems organised around their relevant gameplay functionality.

---

# AI Policy

Legendary Edition is not against the use of AI. AI tools are allowed for light, supportive tasks, such as:

* Suggestions
* Idea development
* Creativity assistance
* Brainstorming
* Other small, supportive tasks

## Custom Enemies and AI

When it comes to **custom enemies**, majority of AI models are not capable for this category.

Most AI models usually write their own `customtimer` functions for custom enemies instead of using the game's existing `customtimer` code. This leads to compatibility issues and behaviour that does not match the game logic.

Because of this, AI-generated custom enemies are expected to be practically impossible in this project.

AI can potentially produce a correct `customtimer` code for a custom enemy. Despite this, an exceptional result requires excessive time and effort:

* Your prompt requires loads of references.
* Responses may need to be regenerated whenever a flaw is found.
* Every result still needs to be checked carefully so that it goes with the game logic.

In most cases, writing the custom enemy yourself is more reliable.

### General Rule

AI may assist with ideas, suggestions, and other small tasks, but **custom enemy code should be written and maintained by a human**.

Human-made custom enemies may still contain errors. Finding and fixing those errors is part of the development process; this helps ensure that each custom enemy works properly with the game's handling logic.

### Using AI for Custom Enemies

If you still want AI to create a custom enemy, you will need to give a capable AI such as Claude, Grok, or GitHub Copilot access to the game's source. Upload the source `.love` file, or use GitHub Copilot to provide access to the project folder. This gives the AI the code and context it needs to follow the game's existing logic.

Using AI for custom enemies is not recommended. Many custom enemies are created by humans, and human-written code is generally a more reliable approach for this project.

## About AI Detection

Even supposing that the game had a good AI detector, it still would not be completely reliable. Majority of AI detectors return random or inconsistent values, so their results should not be treated as proof of anything.

---

**In short:** AI can be a helpful assistant for small things, but it is not exactly capable of making custom enemies for this project.

# Disclaimer

Mari0 AE and the characters, artwork, audio, trademarks and other third-party material used by the project are not owned by this repository's creator.

Legendary Edition is a fan-made modification of Mari0 AE.

---

## 🎮 Mari0 AE — Legendary Edition

**Created by LukeManiac with contributions from the Mari0 AE community.**

**Mari0 AE v13.2 • LÖVE 11.5 • Lua**

---