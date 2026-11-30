#!/usr/bin/env bash
set -euo pipefail

python3 - <<'PY'
from pathlib import Path
import shutil

root = Path(".")
def edit(path, fn):
    p = root / path
    s = p.read_text()
    p.write_text(fn(s))

edit("app_mojo/src/main/res/values/colors.xml", lambda s: (
    s.replace("#91dffb", "#FF8A00")
     .replace("#181818", "#111111")
     .replace("#464646", "#3A2A1B")
     .replace("#242424", "#080808")
     .replace("#232323", "#1B1B1B")
     .replace('<color name="divider">@color/background_overlay</color>',
              '<color name="divider">#FF8A00</color>')
))

ru = (root / "app_mojo/src/main/res/values-ru/strings.xml").read_text()
ru = ru.replace("MJLauncher", "FoxLauncher")
ru = ru.replace('<string name="app_short_name">MJLauncher</string>',
                '<string name="app_short_name">FoxLauncher</string>')
ru = ru.replace('<string name="mcl_tab_wiki">Вики</string>',
                '<string name="mcl_tab_wiki">Настройки</string>')
ru = ru.replace("https://t.me/MojoLauncher", "https://t.me/foxLauncher_news")
(root / "app_mojo/src/main/res/values/strings.xml").write_text(ru)
(root / "app_mojo/src/main/res/values-ru/strings.xml").write_text(ru)
shutil.rmtree(root / "app_mojo/src/main/res/values-en-rGB", ignore_errors=True)

p = root / "app_mojo/src/main/java/git/artdeell/mojo/fragments/MainMenuFragment.java"
s = p.read_text()
s = s.replace("import git.artdeell.mojo.CustomControlsActivity;",
              "import git.artdeell.mojo.CustomControlsActivity;\nimport git.artdeell.mojo.LauncherActivity;\nimport git.artdeell.mojo.prefs.screens.LauncherPreferenceFragment;")
s = s.replace("import git.artdeell.mojo.fragments.GamepadMapperFragment;\n", "")
s = s.replace("Button mNewsButton = view.findViewById(R.id.news_button);",
              "Button mSettingsMenuButton = view.findViewById(R.id.news_button);")
s = s.replace("Button mDiscordButton = view.findViewById(R.id.social_media_button);",
              "Button mTelegramButton = view.findViewById(R.id.social_media_button);")
s = s.replace("mNewsButton.setOnClickListener(v -> Tools.openURL(requireActivity(), Tools.URL_HOME));",
              "mSettingsMenuButton.setOnClickListener(v -> Tools.swapFragment(requireActivity(), LauncherPreferenceFragment.class, LauncherActivity.SETTING_FRAGMENT_TAG, null));")
s = s.replace("mDiscordButton.setOnClickListener", "mTelegramButton.setOnClickListener")
s = s.replace("""
        mNewsButton.setOnLongClickListener((v)->{
            Tools.swapFragment(requireActivity(), GamepadMapperFragment.class, GamepadMapperFragment.TAG, null);
            return true;
        });
""", "\n")
p.write_text(s)

for path in ["app_mojo/src/main/res/layout/fragment_launcher.xml",
             "app_mojo/src/main/res/layout-land/fragment_launcher.xml"]:
    edit(path, lambda s: s.replace('android:drawableStart="@drawable/ic_px_book"',
                                   'android:drawableStart="@drawable/ic_px_sliders"'))

(root / "app_mojo/src/main/res/drawable/ic_social_media.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<layer-list xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <item android:drawable="@drawable/ic_telegram"/>\n'
    '</layer-list>\n')
edit("app_mojo/src/main/res/drawable/ic_telegram.xml",
     lambda s: s.replace("#FF2AABEE", "#FFFFA333").replace("#FF229ED9", "#FFFF7900"))

edit("app_mojo/src/main/java/git/artdeell/mojo/Tools.java",
     lambda s: s.replace('public static String APP_NAME = "MojoLauncher";',
                         'public static String APP_NAME = "FoxLauncher";'))
edit("app_mojo/src/main/java/git/artdeell/mojo/game/GameActivity.java",
     lambda s: s.replace('setTitle("MojoLauncher (" + version + ")");',
                         'setTitle("FoxLauncher (" + version + ")");'))
edit("app_mojo/src/main/res/values/styles.xml", lambda s: s.replace("MojoLauncher", "FoxLauncher"))
edit("app_mojo/src/main/AndroidManifest.xml",
     lambda s: s.replace("@style/MojoLauncher.AppTheme", "@style/FoxLauncher.AppTheme"))
def gradle(s):
    s = s.replace('applicationId "git.artdeell.mjlaunch"', 'applicationId "com.foxlauncher.android"')
    s = s.replace("'git.artdeell.mjlaunch.debug'", "'com.foxlauncher.android.debug'")
    s = s.replace("'git.artdeell.mjlaunch.scoped.gamefolder.debug'", "'com.foxlauncher.android.scoped.gamefolder.debug'")
    s = s.replace("'git.artdeell.mjlaunch.scoped.gamefolder'", "'com.foxlauncher.android.scoped.gamefolder'")
    s = s.replace("'git.artdeell.mjlaunch'", "'com.foxlauncher.android'")
    return s
edit("app_mojo/build.gradle", gradle)

rows = {
 2:[5,6,17,18], 3:[4,5,6,7,16,17,18,19], 4:[4,5,6,7,8,15,16,17,18,19],
 5:list(range(4,20)), 6:list(range(3,21)), 7:list(range(3,21)), 8:list(range(3,21)),
 9:list(range(3,21)), 10:list(range(3,21)), 11:list(range(4,20)), 12:list(range(4,20)),
 13:list(range(4,20)), 14:list(range(5,19)), 15:list(range(6,18)), 16:list(range(7,17)),
 17:list(range(8,16)), 18:list(range(9,15))
}
orange = " ".join(f"M{x},{y}h1v1h-1z" for y,xs in rows.items() for x in xs)
light = " ".join(f"M{x},{y}h1v1h-1z" for x,y in [(5,4),(6,4),(17,4),(18,4),(5,5),(18,5)])
white = " ".join(f"M{x},{y}h1v1h-1z" for y,xs in {
 8:[11,12], 9:[11,12], 10:[10,11,12,13], 11:[9,10,11,12,13,14],
 12:[8,9,10,11,12,13,14,15], 13:[8,9,10,11,12,13,14,15],
 14:[9,10,11,12,13,14], 15:[10,11,12,13]
}.items() for x in xs)
eyes = "M7,9h1v2h-1z M16,9h1v2h-1z M11,13h2v1h-2z"
icon = f'''<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="24" android:viewportHeight="24">
    <path android:fillColor="#FF8400" android:pathData="{orange}"/>
    <path android:fillColor="#FFC470" android:pathData="{light}"/>
    <path android:fillColor="#FFF5E1" android:pathData="{white}"/>
    <path android:fillColor="#121212" android:pathData="{eyes}"/>
</vector>
'''
(root / "app_mojo/src/main/res/drawable/ic_fox_launcher_foreground.xml").write_text(icon)
adaptive = '''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background"/>
    <foreground android:drawable="@drawable/ic_fox_launcher_foreground"/>
</adaptive-icon>
'''
legacy = '''<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@color/ic_launcher_background"/>
    <item android:drawable="@drawable/ic_fox_launcher_foreground"/>
</layer-list>
'''
for name in ["ic_launcher.xml", "ic_launcher_round.xml"]:
    (root / "app_mojo/src/main/res/mipmap-anydpi-v26" / name).write_text(adaptive)
    folder = root / "app_mojo/src/main/res/mipmap-anydpi"
    folder.mkdir(exist_ok=True)
    (folder / name).write_text(legacy)

(root / "app_mojo/src/main/res/drawable/ic_discord.xml").unlink(missing_ok=True)
(root / "app_mojo/src/main/assets/mojo.png").unlink(missing_ok=True)
(root / "app_mojo/mojo_release_next.jks").unlink(missing_ok=True)
(root / "app_mojo/mojo_upload_next.jks").unlink(missing_ok=True)

gitignore = root / ".gitignore"
g = gitignore.read_text()
if "app_mojo/*.jks" not in g:
    gitignore.write_text(g + "\n# Private signing keys must never be committed\napp_mojo/*.jks\n")

readme = """# FoxLauncher

FoxLauncher — лаунчер Minecraft: Java Edition для Android. Проект является пользовательским ребрендингом и модификацией MojoLauncher; MojoLauncher основан на PojavLauncher. Авторские уведомления и лицензии исходного проекта и сторонних компонентов сохранены.

## Возможности

- Запуск Minecraft: Java Edition на Android.
- Управление версиями и профилями игры.
- Установка .jar-файлов и настройка сенсорного управления.
- Тёмное оформление с оранжевыми акцентами и пиксельной лисой.
- Новости сообщества: https://t.me/foxLauncher_news

## Сборка

Нужны Android SDK и JDK 17. Команда сборки:

./gradlew :app_mojo:assembleFullDebug

## Лицензии и благодарности

Основа: MojoLauncher (https://github.com/MojoLauncher/MojoLauncher), основанный на PojavLauncher (https://github.com/PojavLauncherTeam/PojavLauncher). См. LICENSE и лицензии сторонних компонентов. Лицензионные уведомления исходного проекта не удаляются.

FoxLauncher не является официальным продуктом Mojang или Microsoft. Minecraft — товарный знак Mojang Studios.
"""
(root / "README.md").write_text(readme)
(root / "README_RU.md").write_text(readme)
PY

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Apply FoxLauncher branding [skip ci]"
  git push origin HEAD
fi
