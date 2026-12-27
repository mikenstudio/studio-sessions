# GDScript lessons

Short lessons for Godot's own language, starting from zero. This folder is a complete Godot project,
so it's the only one you need to open.

**Status:** trying out the first lesson, in [GDScript basics](basics/README.md).

## Set up once
You need [Godot 4.8](https://godotengine.org/download), the standard version and not the .NET one,
[PowerShell 7](https://learn.microsoft.com/powershell/), and JetBrains Rider, which comes with its
Godot plugins.

1. Tell the tests where Godot is. In PowerShell, with your own path to the file that ends in
   `_console.exe`:

   ```powershell
   [Environment]::SetEnvironmentVariable('GODOT', 'C:\Programs\Godot\Godot_v4.8-stable_win64_console.exe', 'User')
   ```

2. Close Rider and PowerShell, then open them again so they see the new setting.
3. In Rider, choose **File > Open** and pick this `gdscript` folder.

## Do a lesson
1. Pick one from [basics](basics/README.md) and read its `lesson.md`.
2. Open its `exercises.gd` and replace the `TODO`.
3. Pick the lesson's name beside the Run button, then run it. Godot doesn't need to be open.

Or use the terminal, from this folder:

```powershell
.\test.ps1 variables    # one lesson
.\test.ps1              # every lesson
```

**A new lesson starts out failing.** Each failure names the `TODO` it belongs to. The answers are in
each lesson's `solution` folder, so try the hints first.

## Running a game from Rider
You don't need this for the tests. For a project with scenes:
- **Player (GDScript)** talks to the Godot editor, so open the project in Godot first and leave it open.
- If it can't connect, compare the port in Rider's run configuration with the **Debug Adapter** port in
  Godot's **Editor Settings > Network**. The default is 6006.

The rest of Studio Sessions is one folder up, in the [main README](../README.md).
