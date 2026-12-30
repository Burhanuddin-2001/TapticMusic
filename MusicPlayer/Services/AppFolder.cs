namespace MusicPlayer.Services;

/// <summary>
/// The per-user folder for library.db, settings.json and the art cache. A plain path and not
/// ApplicationData.Current, because that API throws in an app installed without a package.
/// </summary>
internal static class AppFolder
{
    internal static string Path { get; } = Directory.CreateDirectory(
        System.IO.Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
            "TapticMusic")).FullName;
}
