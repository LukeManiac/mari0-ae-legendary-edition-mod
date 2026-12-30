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

* 🗂️ The mappack menu, options and Course Maker (text subtabs included) have one new liquid glass tab bar, with an icon over each name and a lens you can drag (see v2.1.0)
* ✨ All liquid glass lights up where you press it (see v2.1.0)
* ⌨️ Fixed a crash when holding Backspace or another repeating key in a GUI entry (see v2.0.0)
* ⏮️ Hold **Ctrl** and **Shift** in the pause menu and **start over from checkpoint** smoothly turns into **start over**, which takes you back to the very beginning of the course (see v2.0.0)
* ⏸️ New **easy pause buffer inputs** setting, and with **SMBX2-styled size change animation** Rival Rumble Royale power-ups no longer stop you and the world keeps moving after everyone's dead (see v2.0.0)
* 🚩 Only your latest checkpoint flag stays on, mappack selection follows the input you used last, the unsaved changes warning, error window and dialog box are liquid glass, and fire and tail attacks finish before a pipe, door or vine takes you (see v2.0.0)
* 🙃 With purple gel gravity, block hits, enemy stomps and custom enemy kill sides now turn with you, and holding jump onto a gel ceiling works (see v2.0.0)
* 🎵 Music changers have a new **top priority** checkbox: a top priority one that's on plays over everything else in the music priority, and it works for custom enemies too (see v2.0.0)
* 🧱 With **Respawn where you died** off, the pause menu stacks **start over**, **accessibility** and **skip course**; camera setting changes show while paused; **skip course** freezes the game while fading; keyboard and joystick are off during the warp fade (see v2.0.0)
* 🎨 Six new shaders: **Amber Terminal**, **Dream Warp**, **Golden Hour**, **LCD Grid**, **Pencil Sketch**, and **Solarize** (see **New Shaders** under v2.0.0)
* 🧭 The options menu's tab dropdown is now a row of icon buttons for **controls**, **skins**, **misc.**, **cheats** and **accessibility**, so any tab is one click away (see **Icon Tabs** under v2.0.0)
* 🛠️ The level editor's tabs and subtabs are icon buttons too (see **Icon Tabs in the Editor** under v2.0.0)
* 💧 Tab names and accessibility descriptions now pop up like drops of liquid glass, on real springs (see **Liquid Jelly Tooltips** under v2.0.0)
* 🪟 The mappack menu sits on a liquid glass panel, like the other menus, in place of the see-through black boxes (see **Glass Mappack Menu** under v2.0.0)
* 💬 The dialog box and its speaker tag are liquid glass too, in place of the see-through black box with a white outline (see **Glass Dialog Box** under v2.0.0)
* 🎬 The intro now plays over endless, randomly made 3D motion graphics (see **Intro Motion Graphics** under v2.0.0)
* 🔍 Liquid glass is clear now: no blur, but shaded like real glass, with a lit curved edge that bends what's behind it, splits its colours along the sides and corners (the same red and blue offset as the separator shader, `seperator.frag`) and bends harder in the corners (see **Clear Liquid Glass** and **Liquid Glass Edges** under v2.0.0). `guiglass.blur` brings the frosted look back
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

**Note:** The four-keybind system remains compatible with original Mari0 AE save data and does not negatively affect it. Running Mari0 AE may remove the secondary, tertiary, and quaternary keybinds from your save data so make sure to backup your data. Since v2.0.0, Legendary Edition keeps a backup of its own settings and puts them back after Mari0 AE (see **Settings Backup** under v2.0.0).

**Mod Production Note:** These changes were made with Claude, Grok, and GitHub Copilot.

---

# Nitpicks

Set nitpicks in `alesans_entities/nitpicks.json`. Some of them are also settings in the accessibility menu (see **Accessibility** under v2.0.0): there, the nitpick is only where the setting starts. Most are boolean options: use `true` to enable them. Settings assigned directly from the JSON keep their supplied value; an omitted setting is `nil`. `letterbox` is applied whenever its key exists, including when set to `false`. `dpifix` accepts `true` (use a scale factor of 2) or a number (use that scale factor). `androidversion` is copied into the Android setting when truthy. `persistenteditortools` is enabled by default when the file exists, and only the explicit value `false` disables it.

A mappack can also have its own `nitpicks.json`, next to its `settings.txt`. Its nitpicks replace the global ones while that mappack is played or edited, and every nitpick it doesn't list keeps its global value (see **Local Nitpick Loading** under v2.0.0).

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
- `automaticenemyreload`: The Course Maker loads every custom enemy again whenever a map is loaded or tested, like before v2.0.0, so you don't have to press **refresh data**.
- `automaticbackgroundreload`: The Course Maker decodes custom backgrounds and foregrounds again whenever a map is loaded or tested, like before v2.0.0, so you don't have to press **refresh data** in the backgrounds tab.
- `automaticanimationreload`: The Course Maker reads every animation again whenever a map is loaded or tested, like before v2.0.0, so you don't have to press the **Animations** tab's arrow button.
- `automaticmapreload`: The Course Maker reads every map and preview again whenever a map is loaded or tested, or the editor panel is opened, so you don't have to press **refresh data** in the **Maps** tab.
- `unlockallworldspersistently`: Unlocks every world in every mappack when the game starts, for good, the same as typing the Konami code in a mappack whose worlds are all unlocked already. Only read from the global `nitpicks.json`.
---

# Changelog

All notable releases and updates to **Legendary Edition** are documented here.

## v2.1.0

### 🧩 New Features

* **Glass Tab Bar:** The mappack menu, the options menu and the Course Maker's main tabs now share one tab bar, with each tab's icon above its name.
  * A lens sits on the open tab. It springs to the next one, stretching as it moves, and magnifies what's under it.
  * Press and drag along the bar, then let go to open the tab under the pointer. Drag far above or below to cancel.
  * The bar swells and lights up while pressed, and stretches when dragged past either end.
  * The options and mappack bars sit at the top of the screen and are the same width. Names shrink to fit where needed.
  * The Course Maker's tiles subtabs (all, smb, portal, custom, animated, objects, entities) and custom subtabs (graphics, tiles, backgrounds, sounds, text, enemies) use the same bar.
  * So do the text subtabs (HUD, ending, castle, level screen, custom HUD). Each name now sits under its icon instead of in a hover tooltip.
  * **Reduce motion** makes the lens jump, with no swelling or stretching.
* **New Tab Icons:** Local, DLC, daily challenge and minigames have their own icons.

### 🐛 Bug Fixes

* The **Animations** tab no longer draws the old tab buttons over the new tab bar.
* Fixed a crash (`attempt to index field 'animationselectdrop'`) when reopening the Course Maker after leaving it from the **Animations** tab.

### ✨ Improvements

* **Glass Characters Hint:** **press M to open your characters folder** in the skins tab is now a liquid glass box that pops in and out like the accessibility descriptions.
* **Press Light:** Liquid glass now lights up where you press it, then fades.
* The tab bar's behaviour follows the Tab Bar from [bilalgursen/liquid-glass](https://github.com/bilalgursen/liquid-glass) (MIT, © 2026 Bilal Abdullah Gürşen), rewritten in Lua for this game.

---

## v2.0.1

### ✨ Improvements

* Added dkhammer and swimwing music to the sounds list.

## v2.0.0

### 🧩 New Features

#### ⏸️ Easy Pause Buffer Inputs

A new nitpick, `easypausebufferinputs`, also found under **accessibility** with the other controls settings. It's off unless you turn it on.

* Presses and releases of player controls made while paused are saved in order.
* The pause menu still reads the same keys.
* Portal clicks count too, except clicks on the pause menu's buttons and sliders.
* Nothing is saved while a quit or save prompt or the controls popup is open, or in online play.

#### ⏮️ Start Over from the Very Beginning

Once you've reached a checkpoint, you can still go back to the start of the course.

* In the pause menu, hold **Ctrl** and **Shift** (either side).
* Press it, by click or keyboard, while both keys are held.
* It's still a death like any other: you lose a life and your form, and **skip course** counts it.
* The change is animated: the button eases to its new width, the letters both labels share glide into place, the others leave and arrive one after another, and a streak of light crosses the button.
* Before you reach a checkpoint the button already says **start over**, so holding the keys does nothing.

#### 🎮 One Input at a Time in Mappack Selection

Mappack selection now takes navigation from whichever of the keyboard, mouse or joystick you used last. Using a different one hands control straight to it, and that first press, click or movement still counts.

For example, pressing a key while a list is still sliding from the mouse wheel stops the slide, so the frame under the cursor can't take your selection back. A key you're still holding stops repeating once you move the mouse or use a joystick.

#### 🫧 Glass Warnings and Dialog Boxes

The Course Maker's unsaved changes warning, the JSON error window and the animation dialog box are liquid glass now, in place of black rectangles with white outlines.

* **Unsaved changes warning:** a glass window over a blurred, lightly dimmed editor.
* **Error window:** a glass window over a blurred background, with a thin divider under the title.
* **Dialog box:** a glass window with a small glass name tag for the speaker.
* **Reduce transparency** and **Increase contrast** (accessibility) apply to all three, like other glass panels.

#### 🎵 Top Priority Music Changers

Music changers have a new **top priority** checkbox in their right-click menu (attribute `toppriority`, off by default). While a top priority music changer is on, its song plays before anything else in the music priority.

The order, from the top:

1. Top priority music changers
2. Mega Mushroom
3. Starman
4. DK Hammer
5. Swimwing
6. P-Switch
7. Other music changers
8. The course's music

* **Several on at once:** the one switched on last plays.
* **Staying on:** switching on a music changer never switches off a top priority one.
* **Waiting underneath:** a normal music changer switched on during a top priority song stays on, and plays once every top priority one is off and no powerup or P-Switch theme is going.
* **Switching off:** the music goes back to the most recently switched on top priority music changer that's still on, then to whatever is next in the order above.
* **Low time:** switching one on during the warning sound cuts the warning off and starts the song straight away.
* **Older courses:** their music changers have **top priority** off, so they work like before.

#### 👾 Top Priority for Custom Enemies

Custom enemies that use a music changer's functions can be top priority too. Give the enemy `"toppriority": true` and it follows the same order as a top priority music changer.

* **Song:** the enemy's `music` value.
* **Staying on top:** an enemy can set a high `playorder` (the music stopper in Super Mario Bros.
* **Stopping:** its song stops with the rest of the music, for example when the player dies.
* **Crash fix:** an enemy using the music changer's stop function, such as Encore's music resetter, no longer crashes the game.

#### 🖥️ Camera-Relative Enemies over Split Screen

Enemies with `xrelativetocamera` or `yrelativetocamera` normally show up in the split screen viewport that covers their spot in the level, usually the one of the player furthest ahead. Give the enemy `"overridesplitscreen": true` and it's drawn once over the whole split screen instead.

* **Position:** the same place on screen as without split screen.
* **Object clones:** splitscreen-overridden object clones, like the game's text, render perfectly: they're drawn once over the whole split screen.
* **Layers:** above the viewports and their borders, below the HUD and menus.
* **One axis:** with only one of the two relative settings, the other axis follows the shared camera.
* **Visual only:** the hitbox stays where it was in the level, so it may not line up with the picture during split screen.

#### 🙃 Head Hits, Stomps and Kills Follow Your Gravity

With gravity pointing left, right or up (from purple gel), blocks and enemies now work from your point of view instead of the screen's.

| Gravity | Hit blocks on their | Stomp enemies on their | Stomp bounces you |
|---|---|---|---|
| Down | bottom | top | up |
| Left | left side | right side | right |
| Right | right side | left side | left |
| Up | top | bottom | down |

* **Blocks:** bumping the old "ceiling" side no longer counts as a head hit unless your gravity is down.
* **Stomping:** works for built-in and custom enemies, and only from the side listed above.
* **Up gravity and plain ground:** landing on ground that isn't a block still gives you normal gravity back.

Custom enemy kill attributes turn with you too. This table shows which sides of the enemy each one covers (`kills` still covers all of them):

| Attribute | Down | Left | Right | Up |
|---|---|---|---|---|
| `killsontop` | top | right | left | bottom |
| `killsonbottom` | bottom | left | right | top |
| `killsonleft` | left | top | bottom | left |
| `killsonright` | right | bottom | top | right |
| `killsonsides` | left, right | top, bottom | top, bottom | left, right |

#### 📦 Mappack Asset Preloading

When **Skip intro** is off, the selected mappack's assets and character skin previews load behind the intro. The menu skips its loading overlay when the mappack assets are ready.

#### 🫧 Liquid Glass Utils Buttons

The **Utils** menu now uses the same liquid glass buttons as the main menu.

#### 📊 Status Overlays During Loading

The FPS, memory, draw calls, battery and time overlays render above everything except the overlay fade (the loading overlay's dimming and its loading text), so they stay visible over warp fades, vignettes and the rest of the screen (see **Warp Fades and Loading** below). The memory and draw-call overlays animate into position, stacked below FPS when the other overlays are visible.

#### 🌑 Warp Fades and Loading

The FPS, memory, draw calls, battery and time overlays are drawn after warp fades and vignettes, so the fade no longer covers them. Before, they were drawn before the fade, so they went black with everything else.

* **Above the fade:** this goes for the fade to black, the fade back in and the vignette, whether the fade is a pipe, a door, a warp or the one before a loading overlay.
* **Under the overlay fade:** while background work runs, the overlays are drawn over the frozen picture, then the loading overlay's dimming and text are drawn over them.
* **Frozen while loading:** while background work runs, the overlays stop updating.
* **After a warp fade:** when the loading overlay follows a fade to black, the overlays are drawn over that black, under the loading overlay's dimming and text, like with any other loading overlay.

#### 🧩 Shaders and Warp Transitions

The **Shaders Don't Affect Transitions** accessibility setting changes the warp fade and vignette render order. When enabled, the warp transition draws after the active shaders.

**Later fixes:**

* **Shaders Don't Affect Transitions** (accessibility) now has a description, like every other accessibility setting.

#### 🎨 New Shaders

* Amber Terminal: Amber phosphor monitor: dark brown to bright amber, a soft glow, scanlines, light noise and a very slight flicker.
* Dream Warp: A slow wobble that breathes in and out, a faint ghost of the picture a moment ago, soft bloom and a lilac pastel wash.
* Golden Hour: Low warm sunlight: amber highlights, rosy shadows, a soft glow around the bright parts and a haze of light from the top right.
* LCD Grid: Handheld screen look: every game pixel is its own cell with dark gaps and faint red, green and blue stripes, slightly washed out.
* Pencil Sketch: Ink-grey outlines and crosshatching that gets denser in the dark parts, over a faint colour wash on grainy paper.
* Solarize: Tones brighter than a threshold flip to their negative, per colour channel.

#### 🧢 Hat Assets

* Removed the poncho hat, moved the aviator hat to ID 34 and added a new cowboy hat as ID 35.

#### 📁 Saving Mappack Content

The mappack directory is now created before saving any content to it, not only when saving a map.

**Later fixes:**

**💾 Saving Built-in Mappacks**

Saving a level in a mappack that comes with the game, such as `smb`, `portal` or `alesans_entities_mappack`, now works. The game saw the mappack's folder inside itself and never made one in the save directory, so there was nowhere to write the file.

#### 🛤️ Smoother Track Grabbing

Tracked objects now snap onto a track when the centre of their hitbox reaches the track hitbox, rather than as soon as any part of the object collides with it. This makes the hand-off smoother.

* When an object reaches the end of a track, it keeps the exact `speedx` and `speedy` it had while moving along it.

#### 🎚️ Animated Keyboard Sliders

Sliders now glide to their new values when changed with the keyboard, including accessibility settings in the options and pause menus. Mouse dragging and typed values still apply straight away.

#### 🎬 Intro Motion Graphics

The intro texts now sit on top of 3D motion graphics, like an After Effects title background. A randomiser rolls one when the game boots, and it keeps moving for as long as the intro is up.

* There are **100 scenes** to roll from: the six first ones (tumbling shapes, a twisting tunnel, linked points, a wire landscape, rippling blocks and glowing ribbons), 28 clouds of dots, 24 wire surfaces, 18 sets of glowing lines, 14 groups of tumbling solids and 10 polygon patterns.
* The middle is darkened and the intro texts are always outlined, so they stay readable.
* **Reduce motion** (accessibility) slows it right down.
* **Skip intro** skips it along with the rest of the intro.
* The intro texts no longer use the author colour (`authorcolour` is gone).
* The letters are liquid glass blobs: rounded and gently wobbling, with a lit rim that bends the graphics behind, under the same colour overlay.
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
* The open tab's button is green with a white icon.
* Hovering a button shows the tab's name under it.
* With the keyboard on the tab row, the open tab's button looks hovered.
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

* Every button is 38 pixels wide with a 4 pixel gap, the same as in the options menu.
* The open tab's button is green.
* **entities** used to sit on its own at the right of the tiles row.
* The editor's buttons are a bit darker than other glass buttons, so the level behind them doesn't hide the icons.

#### 💧 Liquid Jelly Tooltips

The names under the tab icons (in the options menu and the editor) and the accessibility setting descriptions (in the options and pause menus) now move like liquid glass.

* A box grows out of its anchor, then stretches one way while squashing the other until it settles.
* An accessibility description comes out of its left side in the options menu, and out of its bottom in the pause menu.
* Closing, it swells a little and then shrinks away.
* Moving to another tab or setting, the old box goes before the new one pops out.
* Wide boxes, like the descriptions, stretch outwards by less, so they stay near their place.
* **Reduce motion** (accessibility) turns all of this into a plain fade.
* Descriptions still wait a second before showing.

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

* You jump while moving right, still facing left, and press right.
* If you press left after that, before landing, the stored direction is left again, and you face left as you land.
* Each left or right press changes the stored direction.
* With nothing pressed in the air, nothing is stored, so you land facing the way you already were, the same as before.
* A player with a portal gun isn't affected: they face where the gun points, as before.

The stored direction is dropped when you're no longer in the air and in control: swimming, climbing a vine or a fence, turning into a statue, riding a clear pipe, the flagpole, a pipe, a size change animation and so on. With `right` gravity, the presses are swapped the same way walking on the ground swaps them.

**Later fixes:**

**🦔 Custom Characters Using the Player's Fire Function**

* Fixed a crash with characters that run the player's `fire` function on one of their own helper enemies, like the Sonic character.
  * All 11 `self:mmturn()` calls in `mario.lua` and the one in the bumper code in `enemies/grinder.lua` now go through `mario.mmturn(self)`, so it works on any object.

#### 🖼️ Custom Mappack HUD

A mappack can have its own HUD, set up in `hudlayout.json` next to `settings.txt`, with pictures in the mappack's `hud` folder. Without it, the default HUD shows. The daily challenge and minigames always use their own HUD, and errors show a red notice instead of crashing.

* **Top level:** `replacedefault` (default `true`) hides the default HUD, `hideextras` hides collectables, keys, health and neurotoxin when the default is kept, `elements` lists what to draw (later ones on top), and `groups` holds group settings. A plain list of elements also works.
* **Value:** `value` is plain text, a variable (`<var=marioscore>`, `<var=mariolives[1]>` or a list key), an animation number (`<animnumber=name>`) or an image name. `valuetype` is `number`, `string`, `table` or `image`, or left out for auto. `localasset` loads images from the `hud` folder.
* **Formatting:** `mindigits`, `maxdigits`, `round` (`true`, `floor`, `ceil`, a step or `[step, method]`), `default` for missing values, `tostring`, `separator` and `keyseparator`.
* **Offsets:** `valueoffset` takes `add`, `subtract`, `multiply`, `divide`, `mod`, `pow`, `min`, `max`, `reverse`, `abs` or `sqrt`, alone or as a list. For strings and images, `["concat", {"text": "..."}, "start"|"end"|"both"]` adds text around the value.
* **Layout:** `position` is in game pixels on a 400x224 screen (negative counts from the right or bottom). Also `align`, `anchor`, `size`, `outline`, `color`, `imagecolor` and `tags` (per-tag formatting and colour). Colours are `[r, g, b, a]` or a variable holding one.
* **Visibility:** `showif` takes one variable. `if` takes rows of `[value, operator, compare]` joined with `and`/`or` and grouped with `(`/`)`. Operators are `equal`, `notequal`, `greater`, `less`, `greaterequal`, `lessequal`, `exists` and `notexists`.
* **Groups:** `shape` (`none`, `rectangle`, `rounded`, `glass`), `radius`, `anchor`, `heading`, `headinganchor`, `padding`, `color` and `animated`.
* **Extra values:** `hudworld`, `hudtime`, `hudlives`, `hudkeys` and `hudhealth`.
* **Animated images:** `hud/quads.json` sets `quadanchor`, `quadsize`, `quads` and `quadtime` for each picture.

```json
{
    "replacedefault": true,
    "elements": [
        {"value": "<var=marioscore>", "valuetype": "number", "mindigits": 6, "position": [16, 16]}
    ]
}
```

#### 🛠️ Custom HUD in the Course Maker

Edit the HUD under **Custom** → **Text** → **custom hud**.

* **Elements:** pick, add, delete and reorder them from the dropdown. **Ctrl** and **+** duplicates one.
* **Two modes:** creator mode shows every field, including offsets, conditions, colours and group settings. **preview hud** shows a live preview where you can click or drag the selected element.
* **Autocomplete:** value, condition, colour and group fields suggest matching entries.
* **Files:** **save hud** writes `hudlayout.json`, **refresh data** reloads it, **open folder** opens `hud`, and dropping in a `.png` copies it there.

#### 🎚️ Scrollbar Handles

Every scrollbar's handle (in the game, the menus and the Course Maker) now eases to its new size when its scroll range changes, instead of jumping. This covers the height of a vertical scrollbar's handle and the width of a horizontal one's.

* The handle eases out (`ease_out_quad`) to its new size over 0.25 seconds, restarting from where it got to if it changes again, and keeps its place along the track (a list at the bottom keeps its handle at the bottom).
* For example, the custom HUD tab's scrollbar eases when an offset row is added or removed, and the suggestions' scroll bar when the list changes.

#### 🔘 Title Screen Buttons

The title screen's menu items (**continue game**, **player game**, **level editor**, **select mappack**, **options** and **utils**) are now buttons, in the same places as before. They're liquid glass like every other button: they lean towards the mouse, and squash and wobble with a jelly when pressed.

* The selected item looks hovered, whether it was picked with the keys or the mouse.
* **Player game**'s button shows the player count in front of its text (**1 player game**).
* The arrows that used to sit either side of the number are now **←** and **→** buttons, 2 pixels either side of **player game**'s button, liquid glass like the rest.
  * **←** takes a player away.
  * **→** adds a player, up to 4.
  * Hovering either one selects **player game**, and clicking one keeps it selected.
* Left and Right (or A and D) only change the player count while **player game** is selected.
* Hovering a button selects it.
* Pressing a button that opens something (a title screen button, or a mappack frame in the mappack menu) squashes it and wobbles it back straight away while the screen fades out, and it's at rest once the load is done.
* Clicking an item now does exactly what Enter does.
* While the new game warning, the world selection popup or the language menu is open, the buttons can't be hovered.
* With the `disablemouseinmainmenu` nitpick, only the selected button looks hovered, since the mouse doesn't pick items.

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
* Words that ran together are split up: **bullet time**, **player collision**, **time limit**, **scroll factor** and **warp zone text**.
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

* It plays for as long as any player has the swimwing, apart from its last second.
* Like the star theme, it hands over `mariostarrunout` seconds (1, in `variables.lua`) before the swimwing runs out: the music goes back to whatever should be playing then (see **Music Priority** below), while the swimwing itself keeps working until the end.
* Like the star, P-Switch and Mega Mushroom themes, it takes all three extra versions: `swimwing-intro.ogg` plays once before it, `swimwing-fast.ogg` plays instead of it when the time is low, and `swimwing-fastintro.ogg` (or `swimwing-introfast.ogg`) plays once before the fast version.
* A mappack can have its own, with its own versions, in its `sounds` folder.
* Without `swimwing.ogg` (in the game or the mappack), nothing changes: picking up the swimwing leaves the music as it is.
* Picking up another swimwing while the theme is playing doesn't start it over.

#### 🔨 DK Hammer Theme

Getting the DK hammer now plays its own theme, `dkhammer.ogg`.

* It plays for as long as any player has the DK hammer, apart from its last second.
* The same as the swimwing theme, it hands over `mariostarrunout` seconds before the DK hammer runs out, and the music goes back to whatever should be playing then.
* It takes `-intro`, `-fast` and `-fastintro` the same way as the swimwing theme, and a mappack can have its own in its `sounds` folder.
* Without `dkhammer.ogg`, picking up the DK hammer leaves the music as it is.
* Picking up another DK hammer while the theme is playing doesn't start it over.
* A player who dies doesn't count, for the swimwing either, so neither theme can come back during a death.

#### 🛡️ DK Hammer Invincibility

Holding the DK hammer now makes you invincible, the same way a Super Star does, for as long as you have it.

* Nothing that a star protects you from can hurt you: enemies, spikes, munchers, lava with water or spikes on it, poison water, grinders, poison mushrooms and turret shots.
* Touching an enemy kills it, the same as with a star, and it counts towards the star combo.
* Portal turrets you carry explode, Cheep Cheeps swim away from you and icicles break on you, the same as with a star.
* Unlike a star, you don't flash through the star colours, the star theme doesn't play and dark courses don't light up.
* It lasts until the hammer is gone, `mariostarrunout` seconds after its theme has handed over, the same as a star's invincibility lasts past the star theme.
* Falling into a pit, running out of time and anything else a star doesn't protect you from still kills you.

#### ↔️ DK Hammer Direction

The DK hammer now swings the way the player's sprite faces, not the way they're moving.

* With the portal gun, the sprite faces where the gun points, so the hammer comes down on that side, even while walking the other way.
* The hammer's picture, the part of it that hits enemies, and the way built-in enemies it hits are knocked all follow the same side.

#### 💥 DK Hammer Sound

Every enemy killed with the DK hammer now plays `dkhammerhit.ogg`, on top of the usual sound of the enemy being killed.

* It's a sound like any other: a mappack can replace it in its `sounds` folder, the Course Maker's custom sounds list it, and animations can play and stop it by name (`dkhammerhit`).

#### 👀 Bumper Blinking

Bumpers now blink by themselves every now and then, not only after a player bounces off them.

* After its eyes open, a bumper waits a random 1 to 5 seconds (`bumperblinkmin` and `bumperblinkmax` at the top of `enemies/grinder.lua`), then shuts its eyes for 0.15 seconds (`bumperblinklength`), so it never blinks straight after opening its eyes.
* Every bumper picks its own wait, and a new one after every blink, so neighbours don't blink in step.
* Bouncing off a bumper mid-blink starts the usual wiggle and blink straight away, and its random wait starts again once its eyes open.

#### 🌐 New Languages

The game has six new languages: **French** (Français), **German** (Deutsch), **Italian** (Italiano), **Finnish** (Suomi), **Polish** (Polski) and **Dutch** (Nederlands). Pick them in the language menu, the same as the others.

* Each one has every string English has: the menus, the Course Maker, the pause menu, accessibility and its descriptions, the custom HUD tab, Utils and the loading overlays, including the new "saving map..." overlay.
* They're written in lower case like English, and only the strings English writes in capitals use them.
* Labels are kept short so they fit where the English ones do.
* The game's font has no ż, so Polish writes it as z ("może" shows as "moze").
* The new files are `french.json`, `german.json`, `italian.json`, `finnish.json`, `polish.json` and `dutch.json` in `languages`, and `names.json` has their names.
* The "Refreshed ... data" notices, "Could not save map!" and other notices that are in English in every language stay in English in these too.

#### 🎶 Music Priority

The music priority has two new themes, and music changers are part of it now. From the top:

1. Mega Mushroom
2. Starman
3. DK Hammer
4. Swimwing
5. P-Switch
6. Music changers, while one is on
7. The course's music

* Only the highest one that's going plays.
* A theme that's taken over by one above it starts again from its intro when it comes back.
* Without its song, a theme is skipped, so the next one down plays instead.
* **Music changers:** a music changer that's switched on no longer cuts off a powerup or P-Switch theme.
* When every theme is over, the music changer that's on plays its song again, or the course's music if none is on.
* A theme starting stops a music changer's song too.
* The in-game tip about the music priority lists the new order.

#### ⭐ Star Combo

Enemies killed with a Super Star now give a combo, like stomping enemies without landing does, instead of each enemy's own score.

* The first enemy gives 100 points, then 200, 400, 500, 800, 1000, 2000, 4000, 5000 and 8000.
* The combo starts over at 100 whenever you get a star, including a new one while you still have one, and whenever you lose it: when it runs out, or when a Mega Mushroom wears off.
* Bowser still gives no points for a star kill, and doesn't move the combo on.
* This also covers a Mega Mushroom, since it gives you a star.
* Minigames keep the enemy's own score.
* `mario:addstarcombo(points)` gives the next score of the star combo, or `points` when the kill isn't from a star.

#### 🕹️ Konami Code: Every Mappack

* Typing the Konami code in a mappack whose worlds are all unlocked already now unlocks every world in every mappack, in both mappack folders, along with the cheats.
* This is kept for good: `unlockallworldspersistently` is added to `options.txt`, and every time the game starts, every world of every mappack is unlocked again.
* Only worlds that actually exist (with an `N-1.txt` course) are unlocked, the same as the Konami code in one mappack.
* The first time in a mappack, the Konami code still only unlocks that mappack's worlds, like before.
* The `unlockallworldspersistently` nitpick does the same without the Konami code: with it set to `true` in `nitpicks.json`, the game adds `unlockallworldspersistently` to `options.txt` when it starts.
* **Reset All Settings** takes it out of `options.txt` again, along with every unlocked world.

#### ⏪ Respawn at Previous Death

The game now keeps track of every death in the course you're playing, and the pause menu can take you back to them.

* Every death is kept: every player's, in every area of the course, whether **Respawn where you died** (accessibility) is on or not.
* A spot where the player is inside a solid tile (or a block that acts like one) is never kept, so you can't be sent back into a wall.
* Deaths aren't kept in the Course Maker, while testing a course from it, in minigames or in the daily challenge.
* They're forgotten when the course ends, on a game over, when the course is skipped and when you go back to the menu.

While **Respawn where you died** is on, the pause menu has a **respawn at previous death** button.

* It sits just above **skip course**, or above **accessibility** when **skip course** isn't on offer (see **Start Over** below for how the buttons stack).
* The first press takes you back to your last death.
* Dying again adds the new death to the end of the list and brings you back there, so the next press goes to the death before it.
* It's greyed out, and can't be pressed, while there's no earlier death to go back to: before the first death, and once you're back at the first one.
* Pressing it closes the pause menu, and as soon as it has finished closing, every player dies, with their respawn set to that previous death.
* It's a death like any other: you lose a life (a game over if it was your last), you lose your form, and **skip course** counts it.
* The death it causes isn't added to the list, so the next press goes to the death before the one you came back at.
* Opening the pause menu again before it has finished closing calls it off, and the music comes back when the menu closes.
* It isn't shown in the Course Maker, while testing a course from it, in minigames, in the daily challenge or online.
* With the keyboard, Up and Down move through it with the other stacked buttons (see **Start Over** below).
* It's kept clear of the left column's text beside it and inside the pause box, in every language.

**Later fixes:**

* **Respawn where you died** (accessibility) and **respawn at previous death** now keep the spot where you land on the ground.
  * A spot where you really are inside a solid tile still isn't kept, the same as before.

#### 🛡️ Respawn Invincibility

Coming back where you died no longer clears any enemies around you. You come back invincible instead.

* Every player who comes back with **Respawn where you died** (or **respawn at previous death**) spawns in the blinking invincibility animation, the same one you get after a hit.
* While that spawn blink lasts, you're also immune to everything that kills outright, not just to normal hits: custom enemies, lasers, laser fields, lava, poison, turret shots and so on.
* Falling into a pit, running out of time and animation scripts that kill the player still work as usual, since they aren't objects.
* The immunity ends as soon as the spawn blink does.
* A player who comes back already in an animation (a vine start, for example) doesn't get the spawn blink.
* `respawnenemyclearradius` is gone from `variables.lua`, along with the code that kept enemies away from where you came back.

**Later fixes:**

* **Respawn where you died** no longer drops you straight back into the enemy that killed you.

#### 🔁 Start Over

The pause menu has a **start over** button, which starts the course again.

* Pressing it closes the pause menu, and as soon as it has finished closing, every player dies.
* It's a death like any other: you lose a life (a game over if it was your last), you lose your form, and **skip course** counts it.
* Once you've reached a checkpoint in the course (a checkpoint entity or a checkpoint flag), it says **start over from checkpoint** instead, and the course starts again from that checkpoint, in its area.
* **Respawn where you died** doesn't apply to it, so you never come back where you paused.
* Opening the pause menu again before it has finished closing calls it off, and the music comes back when the menu closes.
* It's greyed out, and can't be pressed, once the course is finished, while everyone is dead and while the screen is fading.
* It isn't shown in the Course Maker, while testing a course from it (that has **stop testing level**), in minigames and the daily challenge (they have **restart**), or online.
* Its label is translated into every language the game has, in both versions.

**A taller pause box**

* The pause box now takes 87.5% of the screen's height instead of 75% (`PAUSEMENU_HEIGHTFRACTION` in `game.lua`, with `PAUSEMENU_WIDTHFRACTION` for its width, still 75%), and it's centred up and down: 14 pixels from the top and bottom of the screen, instead of 28 from the top.
* **accessibility** (or **back**) and **skip course** sit at the bottom of the box, 4 pixels above its bottom edge, side by side in the middle.
* Above them there's now room for two buttons stacked on top of each other: **respawn at previous death** just above the bottom row, then **start over** above that.
* Every one of these buttons is in the middle of the pause box, in every language.
* With the keyboard, Down from **shader2** goes to the top of the stack.

#### 📖 Accessibility Descriptions

Every accessibility setting now has a description that says what it does.

* It pops up once the same setting has been hovered with the mouse, or selected with the keyboard, for more than 1 second (`DESC_DELAY` in `accessibility.lua`).
* It's a glass box that pops in from its middle over 0.2 seconds (`DESC_TIME`), and pops back out as soon as you move to another setting, a gap between settings or the **back** button.
* It doesn't show while one of the page's dropdowns is open, while the tabs or the pause menu's pages slide, or while a popup is over the menu.
* **Options menu:** it sits right of the options box, with its middle halfway down the screen, where the controls tab's **F6** note goes.
* **Pause menu:** on the accessibility page, the top of the pause box moves 40 pixels down (`PAUSEMENU_DESCPAN`) as the page slides in, and back up as it slides out.
* Every description is translated into every language the game has.

#### 🎵 Music

The star theme, the princess theme, the P-Switch theme and the Mega Mushroom theme can now have their own intros and fast versions, the same way course music can.

* `starmusic`, `pbutton` and `megamushroom` take all three extra versions:
  * `-intro` plays once before the song.
  * `-fast` plays instead of the song when the time is low.
  * `-fastintro` (or `-introfast`) plays once before the fast version.
* `princessmusic` takes `-intro`.
* Put them next to the song they belong to: in `sounds` in the game, or in a mappack's `sounds` folder.
* A song's versions only come from its own folder.
* When the time runs low, the P-Switch and Mega Mushroom themes switch to their `-fast` versions, the same way the star theme does.
* A mappack's star theme without `starmusic-fast.ogg` is still sped up for low time.
* In Rival Rumble Royale, a music pack's star theme can have its own fast intro too (`star-fastintro.ogg` or `star-introfast.ogg` next to `star.ogg`).
* `pbuttonsound` and `megamushroomsound` still work in the Course Maker's custom sounds and in animations.

**Later fixes:**

* Stopping a song while its intro is still playing now stops the intro too, and the looping part no longer starts afterwards.

* Using **skip course**, **start over** or **respawn at previous death** while a song's intro is playing no longer starts the looping part as the pause menu closes.

#### 👾 Refresh Data

A new **refresh data** button in the Course Maker's custom enemies tab (**Custom → Enemies**), bottom left, where the other tabs have **update image** and **update sounds**.

* It loads every custom enemy again, so changes to their `.json` and image files show up without leaving the editor.
* The entity list and the enemy dropdown update with it.
* A notice says "Refreshed enemy data" when it's done.
* The button is translated into every language the game has.

#### ⚙️ Automatic Enemy Reload

A new nitpick, `automaticenemyreload`. With it on, the Course Maker loads every custom enemy again each time a map is loaded or tested.

#### 🖼️ Background Refresh Data

The custom backgrounds tab (**Custom → Backgrounds**) has a **refresh data** button too, under the animated backgrounds text.

* In the Course Maker, and while testing a map from it, background and foreground pictures are now only decoded once.
* **refresh data** decodes them all again, so changes to a picture show up without leaving the editor.
* New picture files are still found on every map load.
* Outside the Course Maker, nothing is kept: backgrounds load the same way as before.

#### ⚙️ Automatic Background Reload

A new nitpick, `automaticbackgroundreload`. With it on, the Course Maker decodes backgrounds and foregrounds again on every map load, so you never need **refresh data** for them.

#### 🗺️ Map Refresh Data

The Course Maker now reads the mappack's maps once, when you open it from the menu, instead of every time a map loads or the editor panel opens.

* Opening the Course Maker from the menu reads which maps exist and decodes their previews (the pictures in the mappack's `editor` folder).
* Saving a map in the Course Maker only changes that map's entry, and its preview if it gets a new one.
* The **Maps** tab has a **refresh data** button, right under **save level**.
* A map added outside the game shows up after **refresh data**, with new worlds, levels and sublevels added for it if it needs them.
* Pressing it fades the screen to black and shows a "refreshing map data..." overlay ("refreshing course data..." in Better English) while it reads, then fades back in.
* A notice says "Refreshed map data" when it's done.
* **refresh data** doesn't reload the map you have open.
* With `noeditorpreviews` on, the previews aren't decoded at all, since they aren't shown.

#### ⚙️ Automatic Map Reload

A new nitpick, `automaticmapreload`. With it on, the Course Maker reads every map and decodes every preview again each time a map is loaded or tested, or the editor panel is opened, whether anything changed or not.

#### 🎞️ Animation Cache

Mappack animations are now read and decoded once, instead of on every map load. This also speeds up going into subzones in normal play.

* The first map load lists the mappack's `animations` folder (and its subfolders) and decodes every animation file.
* Every load still makes its own animations from what was kept, so nothing that happens to an animation during a course carries over to the next load.
* Creating, saving, renaming or deleting an animation in the Course Maker updates the cache for that file only.
* What's kept belongs to one mappack.

The **Animations** tab has a new button between **save** and **x**, showing the counterclockwise arrow from `graphics/GUI/directions.png` (the same icon as the boo circle's right-click menu).

* Pressing it lets go of every kept animation and reads them all again, so changes made to animation files outside the game show up.
* Changes to the open animation that weren't saved are dropped, so its file's own contents show.
* Hovering over it for a second shows a tooltip under it: "Press this button to reset animations cache".
* The tooltip is translated into every language the game has.
* A notice says "Reset animations cache" when it's done.

#### ⚙️ Automatic Animation Reload

A new nitpick, `automaticanimationreload`. With it on, the animation cache is reset every time a map is loaded or tested in the Course Maker, so every animation is read and decoded again.

#### 🧩 Map Parse Cache

Loading a map now splits up its tiles and turns them into numbers once, then keeps the result.

* Loading the same map again builds it from what was kept, without reading or parsing the file again.
* Every load still checks the file's size and modtime, and the tile counts the map was parsed with.
* The check for custom enemies that don't exist still runs on every load, against the enemies loaded at the time.
* **update image** in the Course Maker's tiles tab (**Custom → Tiles**) lets go of every parsed map, since the checks for tiles that don't exist depend on the tileset.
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

Dropping a new tileset onto the window shows "updating tiles..." too, since it runs **update image**. Each overlay is translated into every language the game has, and so is "refreshing map data..." now.

#### ⏳ Background Loading

Everything that shows a loading overlay (loading a level, the Course Maker, a mappack or save data, testing a level, returning to the menu or editor, saving, and every **update** and **refresh data** button) now does its work in the background instead of stopping the whole program until it's done. The new `overlaytask.lua` handles it.

* The game is frozen while the work runs: nothing updates, keys are kept for later (see **Keys Pressed While Loading** below) and any other input is ignored.
* The work runs a piece at a time, about 33 milliseconds a frame (`OVERLAYTASK_BUDGET`), so the window still gets about 30 frames a second.
* The work gives the frame back inside the long loops: map tiles, custom enemies, animations, custom tiles and sprites, animated tiles, sounds, music, the editor's map list and previews, and **refresh data**.
* The fade to black before an overlay plays frame by frame too, instead of in a loop of its own.
* Meanwhile, the screen shows a picture of the frame taken when the overlay appeared, dimmed, with the overlay's text on top.
* The overlays drawn over the game aren't frozen with it: notices, the FPS, battery and time overlays and the debug graphs keep updating and are drawn live on top, and they're left out of the frozen picture so they never show twice.
* `drawhudstats()` draws the FPS, battery and time overlays and `hudoverlays_update(dt)` keeps notices, those overlays and the debug graphs going.
* Overlays ending in "..." now animate their dots: "", ".", "..", "...", then back to "", one step every 0.5 seconds (`OVERLAYTASK_DOTTIME`).
* The overlay's text is now in the middle of the screen.
* This uses coroutines on the main thread rather than `love.thread`.
* Overlays shown before the game has finished starting up still work the old way: one frame, then the work runs straight through.

**Later fixes:**

* Saving a big map in the Course Maker no longer closes the game.
  * Each tile's text used to be added to the end of one long string, copying everything so far every time: megabytes, tens of thousands of times on a big map.
  * A map with 20,000 tiles or more (`savemapoverlaytiles` in `variables.lua`) saves in the background with the screen faded to black and a "saving map..." overlay ("saving course..." in Better English, translated into every language), so the window keeps responding.
  * Everything that saves the map waits for it: **save level**, Ctrl+S, testing a course, going through a pipe into a sub-area or warp zone in the Course Maker, and saving before going to the menu or another map.
  * If there still isn't enough memory, a red "Could not save map!" notice shows, and the existing map file stays as it was.

#### ⌨️ Keys Pressed While Loading

Keys pressed while a loading overlay is up are no longer lost.

* Every key pressed while the work runs is added to the end of a queue.
* Once the work is done, the nth key of the queue is pressed on the nth frame after the end: the first key on the first frame, the second on the second, and so on.
* A key held down only counts once.
* Each pressed key is let go of on the frame after, unless you're still holding it down.
* If a pressed key starts another load (Enter on a menu, for example), the rest of the queue waits for it.

#### 🚪 Alt+F4

* **Alt+F4** now closes the game straight away, even in the middle of a load.
* The game still shuts down the normal way, so online play is left and the log is still dumped.

#### 🗂️ Options Tab Picker

The options menu's row of tab names (**controls**, **skins**, **misc.** and **cheat**) is now a dropdown.

* It's 205 pixels wide and sits 4 pixels in from the top left corner of the options box, where the controls tab's highlight used to start.
* Picking a tab from it switches to that tab with the usual slide.
* With the keyboard on the tab row, the dropdown looks hovered.
* While it's open, the other keys don't change anything under it.
* Its list opens over the tab below it, and it can still be used while the tabs are sliding.

#### 🎯 Centred Dropdowns

Every dropdown's options are now drawn in the middle of their row instead of at its left edge.

* This includes the option shown in the header, which is centred in the part left of the divider, and the copy of the header at the top of a list too long for the screen.
* An option too long for its row still starts at the left edge, the same as before.
* Custom enemy options keep their icon right before their name.
* Graphical dropdowns (like the skins tab's characters, hats and colours) draw their own options and aren't changed.

#### ⏸️ Pausing While Testing

Testing a course from the Course Maker now pauses like normal play.

* The pause key (Escape, or whatever pause is bound to, on a keyboard or a controller) opens the pause menu instead of going straight back to the Course Maker.
* The game also pauses when its window loses focus while testing, unless `dontpauseonunfocus` is on.
* **Quit to menu** in the pause menu goes back to the Course Maker while testing, instead of the main menu.
* While testing, the pause menu shows **stop testing level** where **save game** (or **suspend**) usually is.
* The pause menu stays on screen through the fade back to the Course Maker, whichever way testing is stopped.

#### ⏹️ Stop Testing Course

The "TESTING COURSE - PRESS ESC TO RETURN" text at the bottom of the screen is now a **stop testing level** button ("stop testing course" in Better English). Its text comes from the `"stop testing level"` key in the language files.

* It sits in the middle of the bottom of the screen, with its bottom edge 4 pixels above the bottom of the game.
* Clicking it goes back to the Course Maker, the same way Escape used to.
* It stays on screen after it's clicked, squashed, and fades to black with the rest of the screen.
* It works while playing and while the pause menu is open.
* Clicking it doesn't shoot a portal, and the click doesn't reach anything in the Course Maker once it opens.
* Its label is translated into every language the game has.

#### ⚙️ Pause Menu Settings

The right side of the pause menu now has more of the misc. tab's settings. From top to bottom:

* **controls:** with **edit** under it, as before.
* **joy deadzone:** with the same slider as in options, under its label.
* **scale:** with a dropdown at the end of its line: *1 to *4, or resizable.
* **letterbox:** with a checkbox at the end of its line.
* **shader1:** and **shader2:**, which were already there, now come after letterbox.

Every change saves the game straight away, like in options. The row selected with the keyboard looks hovered.

#### 💾 Settings Backup

Mari0 AE and Legendary Edition share `alesans_entities/options.txt`. When Mari0 AE saves it, everything it doesn't know is lost: the second, third and fourth keybind pages, the accessibility settings and the other Legendary Edition settings.

* Every time Legendary Edition saves `options.txt`, it starts the file with `savedby:mari0_le;`, and writes the same file to `alesans_entities/options_le_backup.txt`.
* When the game starts, the backup is only used if both of these are true:
  * `options.txt` doesn't start with the marker, so Mari0 AE saved it last.
  * The backup does start with it, so Legendary Edition saved it.
* Then the settings are read from the backup instead, a notice says "mari0 ae changed your settings. restored them from the legendary edition backup!", and `options.txt` is saved again straight away, with the marker.
* If Legendary Edition saved `options.txt` last, the backup isn't used, even if it's different.
* Coming from Mari0 AE for the first time, there's no backup yet, so `options.txt` is read as it is.
* Settings changed in Mari0 AE after that aren't carried over: the backup's settings are used instead.

#### 🗂️ Local Nitpick Loading

Mappacks can now have their own nitpicks. Put a `nitpicks.json` in the mappack's folder (`<mappack folder>/<mappack>/nitpicks.json`, next to `settings.txt`), written the same way as the global `alesans_entities/nitpicks.json`.

* Whenever the mappack's settings load (starting or continuing a game, opening the Course Maker, online play), the game runs `loadnitpicks()` again with the mappack's file on top of the global one.
* Only the nitpicks the mappack's file lists are changed.
* If the mappack has no `nitpicks.json`, every nitpick goes back to its value from the global file.
* Going back to the menu, the daily challenge and the minigames always use the global nitpicks.
* Nitpicks that are also accessibility settings (smooth camera, infinite lives, the physics and camera ones) follow the mappack's file when it lists them, and the player's setting otherwise.
* Taking `noportalgun` or `mariomakergravity` out goes back to the portal gun and the normal fall speed.
* A few nitpicks only work at startup, so they're only read from the global file: `console`, `androidversion`, `pcversion`, `hideandroidbuttons`, `dpifix` and `letterbox`.
* A broken mappack `nitpicks.json` counts as missing, instead of crashing.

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

A setting that does nothing because of another one (skip course after ... deaths while never skip automatically is ticked, rapid hold execution while hold to fire is off, backward smoothing while smooth camera is off, horizontal splitscreen viewports while splitscreen multiplayer is off) is greyed out: its label and widget are dimmed, and it doesn't take clicks or keys until the other setting allows it. A label too long for its line wraps beside a checkbox.

Every change saves straight away. They're saved in `options.txt` as `a11y_<name>:<value>`, and **Reset All Settings** puts them all back to their defaults.

**Motion**

* **Reduce motion:** Animations that scale things fade them instead.
* **Screen shake:** How strong screen shake is, from 25% to 100% in steps of 5%. 100% by default.
* **Shake direction:** Which way the screen shakes: vertical, horizontal or both.
* **Smooth camera:** The `camerasmoothing` nitpick as a setting.
* **Backward smoothing:** The `backwardsmoothing` nitpick as a setting, started from the nitpick the same way.

**Display**

* **Reduce transparency:** Glass panels no longer blur what's behind them.
* **Increase contrast:** Like iOS's Increase Contrast: glass panels are darker and more solid, their rims are brighter and stronger, highlights are easier to see, and grey text (unselected options, hints) is drawn much brighter.
* **Colour filter:** None, protanopia, deuteranopia or tritanopia.
* **HUD outline:** Outlines the HUD in every mappack, the same as a mappack with `hudoutline` on.
* **Text cursor:** How wide a text input's cursor is: normal (2 pixels), large (3) or extra large (4).
* **Reduce flashing:** A Starman no longer flashes the player through colours.
* **Player indicator:** "P1" (or P2, P3, P4) with "↓" under it above every player, in that player's colour with a black outline.
* **Aim line:** The portal gun's dots are replaced by a solid line with a black outline, from the portal gun to where the portal would open, in the colour of the player's first portal.
* **Low time warning:** Once the timer drops below 100, it turns red and pulses, so the warning doesn't depend on hearing the "hurry" sound.

**Gameplay**

* **Game speed:** How fast gameplay runs, from 25% to 100% in steps of 5%. 100% by default.
* **Half-opaque blink:** A player blinking after a hit is drawn at half opacity the whole time instead of blinking.

**Physics**

Nitpicks as settings. Like smooth camera, each one starts as its nitpick the first time the game starts.

* **SMW water physics:** `smwwaterphysics`.
* **Consistent vine speed:** `consistentvinespeed`.
* **Modern size change animation:** `modernsizechangeanimation`.
* **SMBX2-styled size change animation:** `dontfreezeonsizechange`.
* **No air speed cap:** `noairspeedcap`.
* **Inertia physics:** `inertiaphysics`.
* **Easy pause buffer inputs:** `easypausebufferinputs`.

**Assists**

* **Jump buffer:** Pressing jump up to 0.15 seconds before landing jumps as soon as you land.
* **Coyote time:** For 0.1 seconds after walking off a ledge, you can still jump as if you were on the ground.
* **Pit rescue:** Falling out of the bottom of the level puts you back on the last solid ground you stood on, blinking as if you'd been hit.
* **Respawn where you died:** After everyone dies, the next try starts on the last solid ground you stood on in that course and area, instead of the start or a checkpoint.
* **Generous stomps:** Running into an enemy's side while you're coming down with your feet above its middle counts as landing on it, so clipping its edge stomps it instead of hurting you.
* **Infinite lives** and **Infinite time:** The `alwaysinfinitelives` and `alwaysinfinitetime` nitpicks as settings, including what they do in the minigames.
* **Never skip automatically:** Ticked by default.
* **Skip course after ... deaths:** Only while never skip automatically is unticked.
* Skipping never happens, and the button never shows, while testing a course from the Course Maker, in minigames, in the daily challenge or online.

**Camera**

Nitpicks as settings, started from them the same way as the physics ones.

* **Completely centered camera:** `completelycenteredcamera`.
* **Modern multiplayer camera:** `modernmultiplayercamera`.
* **Splitscreen multiplayer:** `splitscreenmultiplayer`.
* **Horizontal splitscreen viewports:** `horizontalsplitscreenviewports`.

**Controls**

* **Toggle run:** Pressing run starts running, and pressing it again stops.
* **Hold to swim:** Holding jump underwater keeps swimming upwards, a stroke every 0.3 seconds, instead of needing a press for each stroke.
* **Hold to fire:** Holding run keeps throwing fireballs, iceballs, superballs, hammers, boomerangs and custom power-up projectiles, one every 0.3 seconds, within the usual limit on how many can be out at once.
* **Rapid hold execution:** With hold to fire on, a throw is tried every frame instead of every 0.3 seconds, so a new projectile goes out as soon as there's room for one under the usual limit.

**Notices**

* **Click to dismiss:** Notices slide in and stay until you click them, with no time limit.

**Options menu**

* Pick **accessibility** from the tab picker, or press Right on the tab row from **cheat**.
* Up and Down move through the settings.

**Pause menu**

* An **accessibility** button sits at the bottom of the pause menu.
* When **skip course** is on offer (see **Never skip automatically** above), its button sits next to **accessibility**.
* The accessibility page has two columns: motion, gameplay, physics and assists on the left, display, camera, controls and notices on the right.
* Pressing Up from the first setting, Escape (or the pause key), or **back** slides back to the pause menu, with the **accessibility** button selected.
* Nothing on either page can be used while they slide.

All labels, categories and options are translated into every language the game has.

**Later fixes:**

**🎥 Camera on Teleports**

When an animation or an enemy teleports a player, the camera now cuts straight to where it's going, with **smooth camera** on or off. The previous and current camera are both set to the new position, so nothing eases over from the old spot, including with the centered and modern multiplayer cameras.

**🎥 Centered Camera and Characters That Move the Player Every Frame**

* Fixed the camera stuttering sideways with `completelycenteredcamera` and camera smoothing both on, while a character like Sonic was in the air.
  * An enemy's `teleportplayer` now only starts that camera transition when it moves the player more than `cameralerp_teleportdist` tiles (4 by default), along either axis.

* **Respawn where you died** (accessibility) now works in sublevels.

* Coming back where you died (or with **respawn at previous death**) where the camera had reached a boundary (the edge of the map or the axe, usually) no longer draws some tiles in the wrong place.
  * The tiles are now built again whenever the camera lands on another tile column or row than the one they were last built for, whatever moved it there.
  * The camera now stops at the axe when it loads, like it does while you play.
  * With **Smooth camera** (accessibility), loading a course now always starts the smoothing over.
  * A camera that would load inside a camera stopper is pushed out of it, to the side you're on.

* With `inertiaphysics` and **Jump buffer** (accessibility) both on, jumping the moment you land on a moving object no longer doubles its speed.

* With `inertiaphysics`, moving objects now pass on their speed while you're blinking invincible: after a hit, after coming back where you died, and when testing a course from a position in the Course Maker.

* With `modernsizechangeanimation`, a player with a Starman now keeps flashing through the star colours while they power up or down, the same as with the classic animations.

* **Coyote time** (accessibility) now jumps as Raccoon, Tanooki, Bunny or Cape Mario.
  * A press that coyote time turns into a jump no longer wags, or plays the tail swing sound.
  * A coyote jump also clears any float or cape flight left over from the air, so it's always a full jump from the ground.
  * Pressing jump once coyote time is over wags like before.

* **Hold to fire** and **Rapid hold execution** (accessibility) now keep throwing while you carry something, like a cube.
  * Carrying something with the use button (a cube, for example) no longer stops the repeats.
  * Carrying something with the run button (a shell or an enemy) still stops them, since a run press drops it.
  * Standing next to something that a run press would pick up still stops them too, so they don't keep picking it up and dropping it.

#### 🧱 Mario Maker Block Physics

A new nitpick, `mariomakerblockphysics`. **Generate Nitpicks File** adds it to an existing file.

* A block that's hit doesn't only move up and back down: it grows from its middle as it goes up, to 1.25 times its size at the top of the bounce (`mmblockbouncescale` in `variables.lua`), and shrinks back as it comes down.
* An item inside the block comes out once the block is back to its normal size, the same moment the bounce ends.
* The sprout sound (or the vine sound) waits for the item too, and plays when it comes out instead of when the block is hit.
* Items take `mmmushroomtime` seconds (0.4 by default, in `variables.lua`) to come out of the block, instead of `mushroomtime` (0.7).
* Coins (and collectables) still come out straight away, as soon as the block is hit.
* `drawbouncetile(img, quad, x, y, bouncescale)` draws a tile scaled from its middle.

**Later fixes:**

* Hitting a block with an item in it no longer crashes the game (`mushroom.lua:133: attempt to compare number with nil`) when there's no `nitpicks.json`.
  * Items now take 0.7 seconds to come out, the same as with `mariomakerblockphysics` off in a `nitpicks.json`.

* With `mariomakerblockphysics`, a block with many coins can be hit again while it's still bouncing, as long as it has coins left.
  * This goes for ? blocks and bricks with many coins.
  * Once it gives out its last coin (it's on its way to becoming a used block), hits are ignored again until its bounce is over, so it can't give a coin it doesn't have.
  * Every other block works the same as before: a ? block or brick with an item, a coin or nothing in it ignores hits until its bounce is over.
  * Without the nitpick, nothing changes.

#### 🚪 Locked Doors

* Opening a key door with a key now stops you in front of it.
* The wait only counts while you're updating, so pausing doesn't use it up, and it holds still while your size is changing.
* If the door can't be entered when the wait is over (in multiplayer, when everyone has to take another one), your controls come back.
* P-doors and key doors now work like normal doors when you hold Up while walking into them: an open one lets you in, and a locked key door opens with your key.
* `mario:trylockeddoor(x, y)` goes through or opens the P-door or key door at `x`, `y`, and returns `true` if it did either.

#### 🪓 Axe Cutscene

Grabbing the axe at the end of a castle now plays a new cutscene. Every new timing is in `variables.lua`.

* The axe disappears and `grabsound` plays.
* Every enemy that isn't on screen is deleted straight away, including ones with `resistseverything` or `resistsenemykill`.
* Every enemy stops where it is, not just Bowser, and its animation stops too.
* Everything in the course freezes for `beforebridgebreaktime` seconds (0.5 by default).
* Then the bridge breaks one block at a time, at the same speed as before.
* While the bridge breaks, no enemy updates at all, including ones with `resistseverything` or `resistsenemykill` and anything that appears in the meantime.
* Once the last block is gone:
  * Enemies with `resistseverything` or `resistsenemykill` carry on like normal, from where they stopped.
  * The other enemies turn to face the player who grabbed the axe and stay completely still.
  * The player who grabbed the axe can move again, but their controls stay off.
  * `turnafteraxeland` seconds (0.25) later, that player turns to face left, whether they've landed or not.
* `beforeenemyfalltime` seconds (1) after the bridge is gone, every still enemy is made to fall, and `bowserfallsound` plays on that same frame.
* Either way, the music stops at that moment, only if any enemy falls.
* `beforeaxeplaytime` seconds (1) after that, the player walks to the end of the course and the course end sound plays, like before.
* `aftercastleendtime` seconds (2) after the course end sound finishes, `scoreringsound` plays and the time left is added to the score, the same way as at the flagpole.
* Falling into water during the cutscene, or walking through an underwater castle, now uses underwater physics: water gravity, slowed speed and the underwater walking speed.
* Falling in water during the cutscene plays the swim falling animation, the same as falling in water during normal play.
* The final castle's ending (the princess's lines and pressing a button to finish) is the same as before.

**Later fixes:**

* Grabbing the axe while swimming now keeps the swim animation playing while you hang still during the freeze and while the bridge breaks.

* Falling during the walk to Toad or the princess after the axe now plays the falling animation, or the swim falling animation in water, and lands back in the running pose.

#### ⌨️ Text Input Keys

Every GUI text input now takes the usual editing keys:

* **Ctrl+←** and **Ctrl+→** jump a word at a time.
* **Ctrl+Backspace** deletes back to the start of the word before the cursor, and **Ctrl+Delete** deletes up to the start of the next one.
* **Delete** deletes the character after the cursor.
* **Home** and **End** go to the start and end of the text.
* **Ctrl+Home** and **Ctrl+End** always go to the start and end of the whole text.
* With text selected, **Delete**, **Ctrl+Backspace** and **Ctrl+Delete** delete the selection.
* Holding **Shift** with any of the movement keys selects text, the same as **Shift+←** and **Shift+→**.

**Later fixes:**

* Shift now gives `"` on `'`, `<` on `,`, `>` on `.`, `|` on `\` and `~` on `` ` ``, in every text input.

### ✨ Improvements

* Quadgroup index crashes occur when attempted to index where quadgroup isn't a table.
* The **stop testing level** button is inactive while the pause menu is open, so it can't be hovered or clicked behind the menu.
* `updateangle` now runs during modern size-change animations, so the player's aim keeps updating.
* Fixed an extra mid-air jump when jumping out of rising water while wearing a Dry Bones shell.
* Dead players are now drawn above the world layers, in front of foreground tiles and objects.
* The music priority only restarts a theme when the right version isn't already playing.
* Removed the interval when adding points from the remaining timer at the end of a course.
* The superball sounds are now fixed because I just had to remove the silence at the start.

#### 🏃 SMBX2-Styled Size Changes Go Further

With **SMBX2-styled size change animation** on:

* picking up a power-up in Rival Rumble Royale no longer stops you
* enemies, blocks and everything else keep moving after every player is dead, while the camera stays put and the timer stops

#### ⏱️ More Precise Frame Time

The FPS counter now shows the frame time to the nearest 3 decimal places, in place of a whole number. Trailing zeros are left off.

* At 225 FPS it shows `4.444 ms` (before, `4 ms`).
* At 200 FPS it shows `5 ms`, and at 0 FPS it still shows `INF ms`.

#### 🚩 One Checkpoint Flag at a Time

* Collecting a checkpoint flag now turns off every other flag you've collected, on this map and all others.
* Your current flag shows as collected when you come back to its map, for example after a trip through a pipe to another sublevel.
* If you load in already touching a flag, you now collect it straight away.

* Changing size while floating, flying, cape flying, in statue form or tail attacking no longer stretches the sprite.
* If raccoon Mario takes a hit while flying or floating, or cape Mario while flying with their hands on the cape corners, and turns into big Mario, they're now in the jump pose, or the fall pose if the character has one and they're moving down.
* If raccoon Mario takes a hit and turns into big Mario while tail attacking, the swing stops and big Mario shows the pose for what you were doing underneath it, such as jumping, running or standing.
* Entering a pipe or door, or climbing a vine to another area, no longer cuts off or freezes a fire or tail attack.

#### 🧱 Pause Menu Button Stack

With **Respawn where you died** off, **start over** was never given a position, so it was drawn in the top left corner of the window. The code that places the stacked buttons looped over a list whose first entry (the respawn button) is missing when that setting is off, and the loop stopped at the gap.

* **Respawn where you died off:** a stack, top to bottom: **start over**, **accessibility**, **skip course**.
* **Respawn where you died on:** unchanged: **start over**, **respawn at previous death**, then a row with **accessibility** and **skip course** side by side.
* **Keyboard and joystick:** Up and Down step through the stack one button at a time.

#### 🎥 Cameras Update While Paused

Changing **splitscreen multiplayer** or **horizontal splitscreen viewports** from the pause menu's accessibility page now fixes the camera at once, even though the game doesn't update while paused. Before, the old layout stayed on screen until the pause menu closed.

* **No splitscreen:** when splitscreen is switched off, the shared camera goes back to the players and the tiles are built for it again.
* **Splitscreen (vertical only):** with **horizontal splitscreen viewports** off, the viewports sit side by side, each with its camera on its player.
* **Splitscreen (horizontal only):** with **horizontal splitscreen viewports** on, the viewports sit one above the other, each with its camera on its player.
* **Switch order doesn't matter:** all three layouts are updated whichever one was on before, and **horizontal splitscreen viewports** can be changed while splitscreen is off, so the next time it's switched on it already has the right layout.

#### ⏭️ Skip Course Freezes the Game

When **skip course** is pressed in the pause menu, the game stays frozen while the screen fades out, as if it were still paused. Before, the pause menu closed and the game ran again under the fade.

#### 🚫 Inputs Off During the Warp Fade

While the warp fade to black is on its way up, no keyboard or joystick input reaches the game. The pause key and the pause button are included.

* **Presses:** key and button presses are ignored, so the game can't be paused, and nothing can be started, during the fade.
* **Held controls:** held keys, joystick buttons, sticks and hats count as let go until the fade is over (`checkkey` and `joystickaxisdown` return false).
* **Releases:** releases still go through, so nothing stays stuck.
* **Mouse:** not affected.

**Later fixes:**

* Mouse input is now off while the screen fades to black, like keyboard and controller input already was.

#### 🖱️ Mouse or Aim Axis, Whichever Was Used Last

A player who uses the mouse (on any keybind page, **Uses the mouse**) and also has aim axes bound (`aimx` / `aimy`) now aims with whichever of the two was used last, only while the game is updating (not paused, not frozen, not in the Course Maker).

* **Moving the mouse:** sets the portal gun to the mouse.
* **Pushing a bound aim axis:** sets the portal gun to the control-dependent inputs.
* **A held stick:** only counts when it has moved since last time, so a stick held still doesn't keep taking the aim back from the mouse.
* **Every keybind page:** the mouse buttons used to shoot for the page 1 mouse owner only, while aiming already followed the mouse owner of any page.
* **Starting point:** the mouse, as before.
* **Without aim axes:** a player who uses the mouse but has no aim axes bound always uses the mouse.

#### 🎛️ Controls Menu Row on Page Change

In the controls menu (the options menu's **controls** tab and the pause menu's controls popup), a page where **Uses the mouse** is on has no **aimx** row or the ones under it. When the page is changed to one of those pages with the keyboard or joystick on **aimx** or a row under it, the selection moves up to the **pause** row, the last row that's left.

#### 🧭 New Game Warning Alignment

The main menu's "starting a new game will delete your existing save!" popup now centres its **new game** and **go back** options as a pair, with the same gap as the reset warning's two options. Before, **go back** was placed with the two lengths subtracted instead of added, so it only lined up when both words were nearly as long as each other.

#### 🎮 Gameplay and Animation

* Players wearing a shoe, stiletto, Lakitu cloud or Dry Bones shell no longer automatically climb vines.
* Animation actions that change player attributes now skip dead players and are discarded, not queued for when they respawn.
* The animation editor's dropdown now animates closed after you choose an option.

#### 🎨 Skins and Sliders

* The skins dropdown keeps the outgoing character's preview intact until its selection animation finishes.
* Arrow-key sliders change by one step on a press.
* Skin sliders no longer start dragging when you click the track away from the handle.
* Saved hats are cleared on startup when the selected character can't wear hats.

**Later fixes:**

- Fixed a crash when holding Backspace or another repeating key in a GUI input.

#### 🛠️ Utils Menu

* Opening a utility resets its unsaved form state, while saved projects and generated files remain untouched.
* Opening the Utils menu selects its first button.

#### 🪟 Editor and Loading

* Liquid glass panels stay transparent while the editor menu zooms in and out, instead of appearing as black areas.
* Liquid glass in the editor menu now bends and splits its colours at its edges by the same amount while the menu zooms in and out as it does once it's open.
* The editor menu, minimap and map resize popups are put on the screen premultiplied while they zoom and fade, like the other editor popups.

#### 💬 Glass Dialog Box

The dialog box that an animation's `dialogbox` action shows at the bottom of the screen is liquid glass now, the same as the menus' windows. Before, it was a see-through black box with a white outline.

* The box is a glass window (`guiglass.window`): rounded corners, a lit rim that bends what's behind it, and a soft shadow.
* The speaker's name tag above it is a small glass pane with the same rim strength, with rounder corners to suit its height.
* The box keeps its size and place (45 game pixels tall, 4 pixels in from the screen's edges), and the text is where it was, so no animation needs changing.
* **Reduce transparency** (accessibility) turns it into plain panes like every other glass panel.
* Nothing about how the text types out has changed: the speed, the sound, the colours and the time before it goes away are all the same.

#### 🪟 Glass Mappack Menu

The **local**, **dlc**, **daily challenge** and **minigames** pages now sit on a liquid glass panel, the same one the options menu uses. The lists are clipped to that panel's area.

* The see-through black backing behind the pages is gone, and so is the extra one shown while DLC downloads.
* On the daily challenge page, the challenge, **highscores** and score boxes are glass too.
* Fixed: while a page slid across, glass on it could show the other page through itself.

#### 🔍 Clear Liquid Glass

The liquid glass no longer blurs what's behind it. It's shaded like real glass instead: you see the game or menu through it sharp, bent by a curved edge and lit from the top left.

* **Clear middle:** the middle of a panel shows the backdrop as it is, with the fill colour laid over it (0.5 by default, up from 0.42, so text on a busy backdrop stays readable).
* **Light on the glass:** a soft window reflection streaks in from the top left and a fainter bounce sits at the bottom right.
* **Rounder edge:** the bent edge is wider, 0.4 of a small panel's shorter side and at most 8 game pixels (before, 0.35 and 6), and bends the backdrop further (`guiglass.refraction` is 2.4, up from 1.6).
* **Pause menu:** the blur over the whole screen behind the pause menu stays.
* **Faster:** with no blur, a panel only copies the frame once and reads it.
* **Frosted glass:** set `guiglass.blur` to 1 or more to get the blur back behind every panel.

#### 🌈 Liquid Glass Edges

The glass bends and splits what's behind it along its sides and corners, so it looks more like a thick piece of real glass. The colour split uses the same idea as the separator shader (`shaders/seperator.frag`): the red channel is read a little one way, the blue channel a little the other way, and green stays put.

* **Sides:** the red and blue reads move across the edge, 2 game pixels each way at the very edge (`guiglass.separation`, the same 2 pixels as the separator shader).
* **Corners:** the split fans out around the curve, and the corners bend the backdrop 1.6 times as far as the sides (and glow a bit more along the inside of the edge), the way a lens bends more where the glass curves in two directions.
* The split is now worked out for the whole edge band.
* It costs 2 extra reads per pixel, only along the edge band (8 game pixels wide at most).
* The Android touch buttons get both changes too, in the size of the game's own picture (they read the game's canvas, a fraction of the window's size).
* **Reduce transparency** (accessibility) still turns the glass into plain panes, so they have no bend, no split and no shading, the same as before.

#### 🫧 Liquid Glass Touch Buttons

The on-screen buttons on Android (the d-pad, **A**, **B**, **U**, **+**, **R**, the portal buttons, **START**, the Course Maker's buttons and the player buttons) are now liquid glass, the same as every other button (see **Liquid Glass** under v1.3.0). Before, they were drawn from `android/skin.png`.

* Each button blurs whatever is behind it, inside its own shape, and its edges bend it like a lens, with the lit rim, the shine and the soft shadow.
* Round buttons (**A**, **B**, **U**, **+**, **R** and the portal buttons) are circles.
* The d-pad shows an arrow on each button, pointing its way.
* **Pressing:** holding a button squashes it wide and leans it a little towards your finger, and it follows your finger while it moves.
* **On:** a button that's switched on is a white pane with black text or icon and a lit rim, like the open tab in the mappack menu, and grows the same 1.03 times without leaning.
* Portal buttons are tinted with your portal colours, as before.
* Being held, switching on or off, and coming and going all ease with `ease_in_out_quad` over 0.25 seconds (`TOUCHGLASS_TIME` in `androidbutton.lua`), the same as the GUI.
* **Reduce transparency** (accessibility) makes them plain panes with a flat outline, the same as the rest of the GUI (see **No Liquid Glass Opacity** below).
* **Increase contrast** makes them darker with stronger rims, and **Reduce motion** stops the squash, jelly, lean and growing.
* The glass reads the game's own picture (400x224), not the window's, so the blur costs the same however big the screen is.
* Where each button goes still comes from `android/skin.json`, so the layout hasn't changed.
* **Your own skin:** a `skin.json`, `skin.png` or `skin.zip` in `alesans_entities` still draws its image, the same as before.
* `"lowres": true` skins draw the glass on the game's picture, at its resolution, reading the same blur as the menus' glass.

#### 🪟 Glass Windows

The see-through black boxes behind these menus are now liquid glass windows, the same as the panels right of the mappack menu's lists (the mappack folder tip and the DLC tip): a glass pane with rounded corners, a bright rim and a soft shadow, blurring what's behind it.

* **Online play:** the top bar (your nick, the config number and your card) and the **join game** and **host game** halves.
* **Lobby:** the settings, the player list and the chat.
* **Player cards** (online play and the lobby's player list) are glass panes with a bright rim, in place of a black box with a white outline.
* **Course Maker:** the **Tools** tab's description of the hovered tool.
* **Options menu:** the window behind every tab (controls, skins, misc., cheat and accessibility).
* **Utils:** the hub, and the page of every tool in it (**Character Formatter**, **Font Renderer**, **Mappack Creator** and the error page).
* The **Font Renderer**'s text box is now glass too, like the GUI's text inputs, with its rim lit while it's typed in or hovered.
* **Reduce transparency** (accessibility) turns them into plain panes like every other glass panel.

#### 🧊 No Liquid Glass Opacity

With **Reduce transparency** in accessibility, panes are no longer fully opaque. Their fill is drawn at 150 of 255 opacity (about 59%), so a little of what's behind them shows through.

* This covers every pane: buttons, checkboxes, dropdowns, text inputs, sliders, scrollbars, right-click menus, popup boxes like the pause menu, notices, the Course Maker's background and the Android touch buttons.
* Coloured panes keep their colour at the same opacity: the red **save** button, the open mappack menu tab, the colour swatches and the portal buttons.
* Nothing behind them is blurred, and there's still no shine or shadow.
* The flat outline is drawn at its own strength, the same as before, so a pane's edge still shows clearly.
* Highlights and dividers on a panel keep their own see-through colour, as before.
* Toggling it still eases over 0.25 seconds, fading the glass out as the pane fades in to its 150.

#### 🦆 Turning While Ducking

A ducking player on the ground can now turn around. Hold left or right while ducking to face that way, without standing up or moving.

* It only works on the ground.
* Holding both left and right at once doesn't turn you.
* It doesn't need any nitpick, `mariomakerplayerphysics` included.
* It doesn't work as a tanooki statue.
* With `right` gravity, left and right are swapped the same way they are when walking on the ground.

#### 🌐 Separate Language Keys

A few words in the language files were used in more than one place, with a different meaning in each. Changing one changed all of them: setting `"custom"` to `"data"` renamed the Course Maker's **Custom** tab, but also the **custom** button in its **Tiles** tab.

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

* Every language file has the new keys, worded like the key they used to share, so nothing changes until a language rewords one.
* Words that mean the same everywhere still share a key: **open folder**, **refresh data**, **back**, **yes**, **no**, **cancel** and the rest.

#### ⏸️ Pause Menu Layout

Both columns of the pause menu (everything but the buttons at the bottom) now sit in the middle of the room the buttons leave them, with their middles level. Before, both stayed at the top of the pause box, leaving a big gap with only **accessibility** under them and barely any room with **respawn at previous death** and **start over** stacked.

* The room runs from the top of the pause box to the top of the highest button under the columns: the bottom row (**accessibility** and **skip course**), then **respawn at previous death** and **start over** when they're on offer.
* Each column is centred in that room on its own, so their middles match to the nearest pixel.
* Neither column goes within 4 pixels of the top of the box (`PAUSEMENU_TOPGAP` in `game.lua`).
* Everything in a column moves together (options, their **>**, sliders, dropdowns and the checkbox).
* A greyed out button still counts.

#### 🧊 No Liquid Glass

A nitpick made liquid glass opaque. **Generate Nitpicks File** added it to an existing file.

* Every glass panel (buttons, checkboxes, dropdowns, text inputs, sliders, scrollbars, right-click menus, popup boxes like the pause menu, notices and the Course Maker's background) becomes a solid pane with the same rounded corners.
* Nothing is blurred, behind a panel or behind the pause menu, and the frame is never drawn to a canvas for the glass to read, as with flat glass quality.
* A pane is fully opaque black, or its own colour, fully opaque: the red **save** button stays red, the open mappack menu tab white, and the colour swatches keep their colours.
* In place of the rim, each pane has a flat outline a game pixel wide, in the rim's colour and strength, so a black button still shows on a black pane.
* Everything still moves the same (lean, hover growth, squash and jelly, pop-ins), **Reduce motion** works as before, and hovering still goes by the shape as drawn.
* It also worked from a mappack's own `nitpicks.json` while that mappack was open.
* **Reduce transparency** (accessibility) later became the saved setting for this effect.
* Toggling **Reduce transparency** or **Increase contrast** now eases the change with `ease_out_quad` over 0.25 seconds (`guiglass.fadetime` in `guiglass.lua`), in real time, so also while paused.
  * Reduce transparency fades the glass out as the opaque pane fades in (and back), with the pause menu's blur.
  * Increase contrast eases everything together: tint and opacity, rim colour and strength, highlights and the brighter grey text.
  * Toggling again partway eases back from where it got to.

#### 🔍 Selected Buttons Grow

The title screen's buttons (**continue game**, **player game**, **level editor**, **select mappack**, **options** and **utils**) and the mappack frames in the mappack menu's **local**, **dlc** and **minigames** lists now grow when they're selected with the keys or a controller, the same as when the mouse is on them.

* It grows by the same amount (1.03 times) and eases the same way, without leaning (unless the mouse is on it too).
* With **Reduce motion** (accessibility), nothing grows, the same as with the mouse.

#### 🟢 Luigi's Suits

* Raccoon Luigi's and Tanooki Luigi's tails now match Mario's.
  * The tail is placed against Luigi's own body, which is taller than Mario's, so it still joins up with his back in every frame.
  * Frames where Mario's tail can't be seen (standing facing forwards, for example) don't show Luigi's either.
* Tanooki Luigi's whole suit now matches Tanooki Mario's, in every frame and every gun pose.
  * The hood has Mario's shape, ears and outline around the face, and Luigi's eyes and moustache stay brown, the same as Mario's.
  * The body has Mario's brown lines down the front and orange belly, the shoes stay brown, and the tail is the same as Mario's.
  * Each part of Luigi is matched to the same part of Mario, row by row, so the suit fits his height.
* Raccoon, Tanooki and Cape Luigi's arms while running at full speed now match Mario's.
* Raccoon and Tanooki Luigi's arms while flying now match Mario's too.
* Cape Luigi's flying frames already matched Mario's, so they haven't changed.
* Raccoon, Tanooki and Cape Luigi now aim the portal gun during the spin attack, the same way Mario does.
* Of Luigi's sprites, only `raccoonanimations.png`, `tanookianimations.png` and `capeanimations.png` in `alesans_entities/characters/luigi` changed.
* Fixed Tanooki Luigi's fire sprite.

#### ⏸️ Pause Menu

* The game stays paused until the pause menu has finished closing.
* The music waits for it too: it comes back once the pause menu has finished closing, instead of as soon as you pick **resume** or press the pause key.
* The pause menu only takes input once it has finished opening.
* The same goes for its prompts (**quit to menu?**, **quit to desktop?**, **save game?** and **save highscore?**): each one only takes input once it has finished opening, and not while it closes.
* Everything behind the pause menu is now blurred, with the same blur as the glass, before the dark layer goes over it.

#### ♿ Accessibility Spacing

* The accessibility settings, in both the options menu and the pause menu, now have 3 pixels of space between each setting, so the pages don't look as cramped.

#### 🛠️ Course Maker

* Map previews on the **Maps** tab's buttons now have rounded corners, running alongside the button's own corners, the same as mappack icons.
* The right-click menus for entities, built-in enemies and custom enemies (`rightclickmenu`, with or without `rightclickmenudisplay`), and the track's **track grabs:** menu, now draw their title and options in the middle of their rows, like the **Maps** tab's right-click menu.

#### 🐛 Wiggler

* Wigglers now resist fire: fireballs bounce off the head and every piece of the body with the block hit sound, the same as dry Goombas.
* A new death animation.
  * Its body follows the head the way it does while it walks: every piece follows the exact path the head takes, 10/16 of a tile behind the piece in front, so the body slides in behind the head, goes up after it and comes back down after it.
  * Hitting any piece of the body kills the whole Wiggler this way.
  * If the head falls out of the course first, the rest of the body carries on falling by itself at the speed it had.
* With `mariomakerblockphysics`, a ? block (or a brick with something in it) now only turns into a used block once its bounce is over: after it has grown and shrunk back to its normal size, the same moment the item comes out.
  * While any block bounces, hitting it again is ignored completely, without even the bump sound, until its bounce is over.
  * Hidden blocks still show straight away when they're hit, and broken bricks still break straight away.
  * Without the nitpick, blocks change as soon as they're hit, like before.
* The mappack menu's tabs (**local**, **dlc**, **daily challenge** and **minigames**) are now buttons, in the same places and the same sizes as before.

#### 🛹 Inertia Physics

With `inertiaphysics` (or **Inertia physics** in accessibility), conveyor belts, red seesaws and parabeetles now pass on their speed too, like every other moving object.

* **Conveyor belts:** Jumping or walking off a belt keeps its speed, so you fly off the way it was going, faster on fast belts.
* **Red seesaws:** Jumping or falling off a red seesaw keeps the speed of the spot you stood on.
* **Parabeetles:** Jumping or falling off a parabeetle keeps its speed, so you fly off the way it was flying, faster off a green one.
* Getting on works the same as for other moving objects: landing on a belt or red seesaw with speed from another moving object makes your speed relative to the new one.

#### 🪓 Axe Cutscene

The axe cutscene now only grabs custom enemies that can kill the player. A custom enemy counts when any of `kills`, `killsontop`, `killsonbottom`, `killsonsides`, `killsonleft`, `killsonright` or `killsonpassive` is on at the moment the axe is grabbed.

* Those are deleted when they're off screen, stopped, turned to face the player, animated and made to fall, the same as before.
* A custom enemy with its `enemy` parameter on (`"enemy": true` in its `.json`) is never grabbed, even if it can kill the player.
* Every other custom enemy (a platform, a decoration, a coin, an enemy that runs the mappack's logic...) is left alone, the same way as ones with `resistseverything` or `resistsenemykill`.
* Built-in enemies are grabbed the same as before.

#### 🧱 Corner Clipping and Hitting Rows

**Corner clipping**

* Bonking a block with your head while only just reaching under its side slides you past its corner, the same as before.
  * Reaching 0.25 or less into the block slides you past it.
  * It works the same from both sides: your right side into the block's left side, and the block's right side into your left side.
  * It only happens when there's nothing solid beside the block on that side, like before.
  * This covers tiles, button blocks and frozen coins.
* A minigame's `cornerslide(x, y, player)` now runs when you slide past a tile's corner on either side.

**Corner clipping on objects**

* Objects that act like blocks now slide you past their corners too, the same way tiles do: POW blocks, conveyor belts, snake blocks, springs (big and small), ON/OFF switch buttons, clear pipes, and flip blocks with all their variants (action blocks, ON/OFF switch blocks, propeller boxes and cannon boxes).
  * Reaching `cornerclipdist` (0.25 of a tile) or less into one of their sides slides you past it, from either side, as long as nothing solid is beside it on that side and there's room for you there.
  * Tiles, blocks and these objects count as solid beside it.
  * You slide past before the object reacts, so a POW block doesn't go off, a flip block doesn't flip, an ON/OFF switch doesn't switch and there's no bump sound.
  * Wide objects (belts and big ON/OFF switch buttons) work from their outer sides, however wide they are.
  * It doesn't happen while Huge or Mega, with your gravity turned by gel, inside a clear pipe, or on an object you're carrying.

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
* Controller presses now check the controls in the same order as everything else: run, reload, use, left, right, up, down.
* Portal 1 and Portal 2 still work the way they did, outside the helpers.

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

#### 🛠️ Course Maker

* Loading a map in the Course Maker, or testing one, is faster.
* Changes to enemy files made while the editor is open are now picked up with **refresh data** instead of by loading a map.
* Loading a map in the Course Maker no longer decodes its background and foreground pictures again when an earlier map already used them.
* Loading a map, testing one and opening the editor panel no longer check every map file in the mappack.
* **save level** in the **Maps** tab is now one line tall, so **refresh data** fits under it.
* The **Maps** tab's right-click menu draws its title and options (**copy**, **paste** and **delete**) in the middle of their rows.

#### 🎚️ Slider Tracks

* The skins tab's **coop portal 1 colour** and **coop portal 2 colour** sliders now have the same liquid glass track as every other slider, with the hue bar inside it.
* The skins tab's red, green and blue sliders and the Font Renderer's colour sliders are glass the same way, with their gradients inside.
* None of these tracks has a black frame behind its colours any more.
* Loading a map no longer reads and decodes every mappack animation again.
* Loading a map that was already loaded no longer reads and parses its file again, unless the file or the tileset changed.

### 🐛 Bug Fixes

* The **press a key** box for controls now wraps long text and grows to fit it, in both the options menu and the pause menu.
* Music set by an animation no longer carries over to the next map.
* The **playmusic** animation action no longer cuts off sound effects.
* Custom enemies no longer sometimes report a missing **animationstart** frame when the JSON has one.
* A custom enemy built on a `base` now overrides the base's settings however its keys are capitalised.
* Changing a word in a language file now only changes it where it means that thing (see also **Separate Language Keys** above).
  * Custom enemy categories (enemy folders, or `editorcategory`) are shown exactly as named, never translated.
  * New keys: the **Tiles** tab's built-in categories (`"entity category level markers"`, `"entity category platforming elements"`, `"entity category items"`, `"entity category enemies"`, `"entity category i/o objects"`, `"entity category gates"`, `"entity category portal elements"` and `"entity category custom enemies"`; the **Custom** tab's **enemies** keeps `"enemies"`), the Font Renderer's `"align left"`, `"align center"` and `"align right"` (it used the controls' `"left"` and `"right"`), the Mappack Creator's tabs (`"mappack creator general"`, `"mappack creator worlds"`, `"mappack creator hud"`, `"mappack creator text"`, `"mappack creator course"` and `"mappack creator create"`), its `"ending colour:"` (the skins tab keeps `"colour:"`), its camera (`"camera default"`, `"camera centered"`, `"camera forward only"`) and portal gun options (`"portal gun normal"`, `"portal gun none"`, `"portal gun 1 only"`, `"portal gun 2 only"`, `"portal gun gel"`), its `"no subzones"`, and Jumping Juggle Jamboree's `"wind none"`.
  * Every language file has the new keys, worded like the key used before.
* With **Continue subzone music** on, going into a subzone while the Mega Mushroom theme was playing no longer leaves the subzone silent.
* The mappack menu now lists the same mappacks as Mari0 AE.
  * `options.txt` only has `modmappacks` in it when the mappack folder (misc. tab) is `alesans_entities/mappacks`, and Mari0 AE reads a file without it as `mappacks`.
  * Now a file without `modmappacks` means `mappacks`, as in Mari0 AE.
* Spin attacking with the cape while wearing any hat but the standard one (hat 1) no longer draws the hat facing the wrong way.
* Fixed an issue with Glados's "Well, you found me.
* Custom enemies with `platform` now carry you properly while they fall, for example a tracked one that runs off the end of its track.
* Custom enemies with `trackplatform` now keep carrying you after they fall off the end of their track.
* Testing a course from the Course Maker with the editor panel open no longer leaves the panel's buttons, dropdowns and text inputs clickable while you play.
* Nothing can carry a player while they're on the flagpole any more: holding on while the others catch up, sliding down, or waiting at the bottom before walking off.
* Nothing carries a dead player any more.
* Coins and collectables now have the same height as a regular tile when it comes to collecting them.
  * Ducking under a coin or collectable no longer collects it.
  * A big player in mid-air no longer collects a coin or collectable in the tile above them that their hitbox doesn't reach, and always collects one in every tile their hitbox does reach.
  * Just touching the edge of the tile doesn't count.
  * This covers small, big and every other size.
* In Rival Rumble Royale, sudden death can no longer leave split screen on after the battle.
* Music now plays again after the volume is turned up from 0%.
* `starmusic-intro.ogg` and `princessmusic-intro.ogg` now actually play.
* A mappack star theme with `starmusic-intro.ogg` but no `starmusic-fast.ogg` no longer plays an intro before the fast star theme only.
* With **Continue subzone music** on, going into a subzone while the fast star theme was playing kept it playing as the course music.
* Deleting a map from the **Maps** tab's right-click menu now takes its preview off the button straight away.
* The **Maps** tab's right-click menu now pops out with its jelly every time it opens.
* The **Maps** tab's right-click menu now animates closing too, instead of vanishing.
* While a right-click menu on an entity opens and closes in the Course Maker, the selected tile or entity is no longer drawn at the cursor, fading out and back in with the menu.
* Falling after the flagpole in an underwater course now uses underwater gravity.
* Falling in water after the flagpole or in the axe cutscene now plays the swim falling animation, like normal.
* Animation walks (an animation's walk action) only move the walking frames while the player is on the ground.
* Falling during an animation walk now plays the regular falling animation, or the swim falling animation with underwater gravity in water.
* Landing after a fall during the flagpole, axe or animation walk cutscenes now puts the player back in their running pose, or their standing pose if they aren't moving.

#### 🟪 Holding Jump onto Purple Gel

Jumping onto purple gel on a ceiling while still holding jump now sticks you to it properly. Before, the game thought you were still falling until you let go of the button.

#### 👟 Stomp Bounces with Up Gravity

Bouncing off some enemies with up gravity used the wrong bounce speed, which could break your movement. They now bounce you away normally.

#### 🧗 Falling Off a Fence

Climbing down off the bottom of a fence now switches to the regular falling animation. Before, the player let go of the fence but kept the fence climbing pose while falling.

#### 🧱 Silent Head Hits in Split Screen

**Minigame note:** in Rival Rumble Royale, a human player hitting a regular tile (such as the overworld ground tiles) with their head now plays `blockhitsound`. Before, it was often silent with three or four viewports.

The same check is used in all split screen, so other things that only happen on screen now cover the whole of each viewport too.

#### 🚪 Warps and Fades

* The whole game now freezes while the screen fades to black.
* **Multiplayer:** the pipe countdown starts as soon as any player starts warping or enters a door.
* **Multiplayer:** vines that lead to another subzone now use the same delay.
* **Multiplayer:** while a level warp is waiting, players can only join it.
* Fixed the walk animation freezing when entering a horizontal pipe from a platform.

#### 🌟 Kirby Character HUD

Fixed the HUD of the [Kirby character](https://forum.stabyourself.net/viewtopic.php?t=5533) drawing out of place, with the health bar over the ability name. Camera-relative enemies now keep any position their custom timer or movement gives them, and still follow the camera without lag.

The same fix also brings back the health bars on enemies Kirby attacks, which didn't show in Legendary Edition before. They're part of the character and share the HUD's camera-relative settings, then move to their enemy.

#### 🔔 Notices

* Notices now show their rounded corners.
  * The cut now only goes along the top, so a notice still slides out from under the one above it.

#### 🎩 Player Cards and Hats

* Player cards (online play and the lobby) now show every run frame a character has, in order.
  * The animation still moves on every 0.1 seconds (`runanimationdelay`).
* Hats on player cards are now in their own colours, the same as in the skins menu.
  * The card also draws its layers in the skins menu's order: the colourables, then the hats, then the uncoloured layer on top (under the hats for a character with `portalgununderhat`).
* The Course Maker's level screen preview (**Custom** → **Text** → **levelscreen**) now draws the hat at the character's own `idle` hat offset, the same as the real level screen.
* The level screen, its preview in the Course Maker and the player cards now only draw a hat where the game does:
  * not for a character that can't wear hats (`"hats": false`, which the skins menu shows as **disabled**),
  * and not when the character's hat offset for that pose isn't two numbers: an SE character's offsets, or a pose whose offsets are one per frame without one for that frame.
  * A character's own `hatoffsets` are used for its pose, the same as before: `idle` on the level screen, and `running` for the card's run frame.

#### 🦝 Raccoon and Tanooki

* The P-speed sound (`raccoonplane.ogg`) now always plays while a Raccoon or Tanooki player is at P-speed or flying.
  * Each frame, a player at P-speed or flying starts the sound again if it isn't playing.
* Holding down while flying as Raccoon or Tanooki no longer makes the player duck.

#### ↔️ Horizontal Gravity Handling

* Walking on walls (purple gel's left and right gravity) now turns the player's hitbox on its side along with the sprite.
  * The hitbox turns when the gravity changes, keeping the edges the player stands on before and after where they were.
  * Ducking on a wall no longer moves the hitbox down.
  * The sprite is drawn on the turned hitbox the same way it sits on the hitbox the normal way up, hats, capes and the rest included.

#### 🎥 Camera

* Ducking no longer moves the camera, whatever the player's gravity.
  * Before, only the centred, modern multiplayer and split screen cameras did this, and only with normal and upside-down gravity.
  * On a wall, the hitbox stands up away from the wall: left for `right` gravity and right for `left` gravity (see **Horizontal Gravity Handling** above).

### ❌ Removals

The `debugGraphs` nitpick and its graph library have been removed, along with the FPS, memory, frame-time and draw-call graphs. FPS, memory and draw calls are now available as independent overlays.

---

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
* Help with creating custom enemies
* Other small, supportive tasks

## Custom Enemies and AI

You can create **custom enemies** with the help of AI.

Simple enemies are the easiest place to start. Enemies with a **complex setup** will need loads of resources, such as:

* Plenty of references, including the game's source and similar custom enemies.
* A clear description of how the enemy should behave.
* Several rounds of testing, fixing and regenerating.
* A lot of time, and possibly a lot of AI usage.

### Using AI for Custom Enemies

Give a capable AI such as Claude, Grok or GitHub Copilot access to the game's source. Upload the source `.love` file, or use GitHub Copilot to provide access to the project folder. This gives the AI the code and context it needs to follow the game's existing logic.

Watch out for AI writing its own `customtimer` functions instead of using the game's existing `customtimer` code. This leads to compatibility issues and behaviour that doesn't match the game logic.

### General Rule

AI can help you make custom enemies, but **you're responsible for checking and testing the result**. Both AI-made and human-made enemies may contain errors, so make sure each one works properly with the game's handling logic.

## About AI Detection

Even supposing that the game had a good AI detector, it still would not be completely reliable. Majority of AI detectors return random or inconsistent values, so their results should not be treated as proof of anything.

---

**In short:** AI can help you make custom enemies, but complex ones will need loads of resources.

# Disclaimer

Mari0 AE and the characters, artwork, audio, trademarks and other third-party material used by the project are not owned by this repository's creator.

Legendary Edition is a fan-made modification of Mari0 AE.

---

## 🎮 Mari0 AE — Legendary Edition

**Created by LukeManiac with contributions from the Mari0 AE community.**

**Mari0 AE v13.2 • LÖVE 11.5 • Lua**

---