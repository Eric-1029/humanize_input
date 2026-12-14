# Windows installer

Inno Setup script for the Windows app's `setup.exe`. It installs per user to `%LOCALAPPDATA%\Programs\humanize_input` (no admin rights needed) and adds a Start Menu shortcut, an optional desktop shortcut and an uninstaller.

The installer must stay per user: the app writes `settings.ini` next to its exe, so it can't live in Program Files.

## Build

Requires the .NET 8 SDK and Inno Setup 6. Run from the repository root.

1. Publish the app as a self-contained single file:

   ```powershell
   dotnet publish src\HumanizeInput.App\HumanizeInput.App.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -o dist\publish-win-x64
   ```

2. Compile the installer, passing the version from `HumanizeInput.App.csproj`:

   ```powershell
   iscc /DAppVersion=1.1.5 installer\windows\humanize_input.iss
   ```

   The output is `dist\humanize_input-v<version>-win-x64-setup.exe`.

### On Linux

Both steps also work on Linux:

- `dotnet publish`: add `-p:EnableWindowsTargeting=true` and use `/` paths.
- Inno Setup: install it into a wine prefix, then run `wine 'C:\path\to\ISCC.exe' /DAppVersion=1.1.5 installer\windows\humanize_input.iss`.

Under wine the WPF app itself crashes after startup, so test the installed app on real Windows.

Keep `AppId` in the script unchanged, so that new versions upgrade the existing install instead of adding a second one.
