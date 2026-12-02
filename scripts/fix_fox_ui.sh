#!/usr/bin/env bash
set -euo pipefail

LOGO_B64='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'
FOREGROUND_B64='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'
printf '%s' "$LOGO_B64" | base64 --decode > "$RUNNER_TEMP/foxlauncher-logo.webp"
printf '%s' "$FOREGROUND_B64" | base64 --decode > "$RUNNER_TEMP/foxlauncher-foreground.webp"

RES="app_mojo/src/main/res"
mkdir -p "$RES/drawable"
cp "$RUNNER_TEMP/foxlauncher-foreground.webp" "$RES/drawable/foxlauncher_icon_foreground.webp"

# Replace every density-specific icon; Android was still selecting old raster assets.
for density in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  dir="$RES/mipmap-$density"
  mkdir -p "$dir"
  cp "$RUNNER_TEMP/foxlauncher-logo.webp" "$dir/ic_launcher.webp"
  cp "$RUNNER_TEMP/foxlauncher-logo.webp" "$dir/ic_launcher_round.webp"
  cp "$RUNNER_TEMP/foxlauncher-foreground.webp" "$dir/ic_launcher_foreground.webp"
done

cat > "$RES/drawable/ic_fox_launcher_foreground.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<bitmap xmlns:android="http://schemas.android.com/apk/res/android"
    android:src="@drawable/foxlauncher_icon_foreground"
    android:gravity="center" />
XML

cat > "$RES/mipmap-anydpi-v26/ic_launcher_foreground.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<bitmap xmlns:android="http://schemas.android.com/apk/res/android"
    android:src="@drawable/foxlauncher_icon_foreground"
    android:gravity="center" />
XML

python3 - <<'PY'
from pathlib import Path
import re

root = Path("app_mojo/src/main/res")

def patch(path, fn):
    p = Path(path)
    if not p.exists():
        raise SystemExit(f"Required FoxLauncher file is missing: {path}")
    old = p.read_text(encoding="utf-8")
    new = fn(old)
    if new != old:
        p.write_text(new, encoding="utf-8")

# Solid black surfaces and orange interface accents.
def patch_colors(s):
    values = {
        "minebutton_color": "#FF8A00",
        "minebutton_secondary": "#1A1A1A",
        "background_app": "#000000",
        "background_overlay": "#141414",
        "background_status_bar": "#000000",
        "background_bottom_bar": "#080808",
        "icon_outline_color": "#FF8A00",
        "divider": "#FF8A00",
    }
    for name, value in values.items():
        pattern = rf'(<color name="{re.escape(name)}">)[^<]*(</color>)'
        s, count = re.subn(pattern, rf'\g<1>{value}\g<2>', s, count=1)
        if count == 0:
            raise SystemExit(f"Color resource not found: {name}")
    return s
patch(root / "values/colors.xml", patch_colors)

# Force Android/AppCompat controls, preferences, sliders and switches to orange.
def patch_styles(s):
    items = {
        "colorPrimary": "#FF8A00",
        "colorPrimaryDark": "#000000",
        "colorAccent": "#FF8A00",
        "android:colorAccent": "#FF8A00",
        "colorControlActivated": "#FF8A00",
        "android:colorControlActivated": "#FF8A00",
        "colorControlHighlight": "#66FF8A00",
        "android:colorControlHighlight": "#66FF8A00",
        "colorButtonNormal": "#242424",
        "colorControlNormal": "#FF8A00",
        "android:colorControlNormal": "#FF8A00",
        "android:windowBackground": "@color/background_app",
        "android:colorBackground": "@color/background_app",
    }
    match = re.search(r'(<style name="FoxLauncher"[^>]*>)(.*?)(</style>)', s, re.S)
    if not match:
        raise SystemExit("FoxLauncher base theme style not found")
    body = match.group(2)
    # Strip legacy switch-thumb attributes left by earlier builds; Android marks them private.
    body = re.sub(r"\s*<item name=\"(?:android:)?colorSwitchThumbNormal\">.*?</item>", "", body)
    for name, value in items.items():
        pattern = rf'(<item name="{re.escape(name)}">).*?(</item>)'
        if re.search(pattern, body):
            body = re.sub(pattern, rf'\g<1>{value}\g<2>', body, count=1)
        else:
            body += f'\n        <item name="{name}">{value}</item>'
    return s[:match.start(2)] + body + s[match.end(2):]
patch(root / "values/styles.xml", patch_styles)

# The Play button uses a custom 9-patch background; tint it explicitly orange.
play_button = Path("app_mojo/src/main/java/com/kdt/mcgui/MineButton.java")
s = play_button.read_text(encoding="utf-8")
needle = "setBackground(ResourcesCompat.getDrawable(getResources(), R.drawable.mine_button_background, null));"
tint = needle + "\n\t\tsetBackgroundTintList(android.content.res.ColorStateList.valueOf(Color.rgb(255, 138, 0)));"
if tint not in s:
    if needle not in s:
        raise SystemExit("MineButton background initialization not found")
    s = s.replace(needle, tint, 1)
play_button.write_text(s, encoding="utf-8")

# Remove the extra top-right sliders/settings shortcut in both orientations.
for layout in [root / "layout/activity_mojo_ui.xml",
               root / "layout-land/activity_mojo_ui.xml"]:
    if layout.exists():
        s = layout.read_text(encoding="utf-8")
        s = re.sub(r'\n\s*<ImageButton\s+android:id="@\+id/setting_button"[\s\S]*?/>', '', s)
        s = re.sub(r'^\s*android:paddingEnd="@dimen/_52sdp"\s*\n', '', s, flags=re.M)
        layout.write_text(s, encoding="utf-8")

# Remove the shortcut listener and its view binding from the activity.
activity = Path("app_mojo/src/main/java/git/artdeell/mojo/LauncherActivity.java")
s = activity.read_text(encoding="utf-8")
for line in [
    "import android.view.View;\n",
    "import android.widget.ImageButton;\n",
    "import androidx.annotation.NonNull;\n",
    "import git.artdeell.mojo.prefs.screens.LauncherPreferenceFragment;\n",
    "    private ImageButton mSettingsButton;\n",
    "        mSettingsButton.setOnClickListener(mSettingButtonListener);\n",
    "        mSettingsButton = findViewById(R.id.setting_button);\n",
    "        getSupportFragmentManager().unregisterFragmentLifecycleCallbacks(mFragmentCallbackListener);\n",
]:
    s = s.replace(line, "")
s = re.sub(r'\n    /\* Allows to switch from one button "type" to another \*/[\s\S]*?\n    \};\n', '\n', s)
s = re.sub(r'\n    /\* Listener for the settings fragment \*/[\s\S]*?\n    \};\n', '\n', s)
s = re.sub(r'\n    @Override\n    protected void onStart\(\) \{\n        super\.onStart\(\);\n        getSupportFragmentManager\(\)\.registerFragmentLifecycleCallbacks\(mFragmentCallbackListener, true\);\n    \}\n', '\n', s)
if re.search(r'mSettingsButton|setting_button|mSettingButtonListener|mFragmentCallbackListener|FragmentLifecycleCallbacks', s):
    raise SystemExit("Stale settings-button code remains in LauncherActivity")
activity.write_text(s, encoding="utf-8")

# Keep Settings accessible from the main menu, but remove the extra language toggle.
pref = root / "xml/pref_main.xml"
s = pref.read_text(encoding="utf-8")
s = re.sub(r'\n\s*<SwitchPreferenceCompat\s+android:title="@string/preference_force_english_title"[\s\S]*?/>', '', s)
pref.write_text(s, encoding="utf-8")

# Make names and social links consistent for every shipped locale.
for p in root.glob("values*/strings.xml"):
    s = p.read_text(encoding="utf-8")
    s = s.replace("MJLauncher", "FoxLauncher").replace("MojoLauncher", "FoxLauncher")
    s = re.sub(r'https?://discord\.gg/[A-Za-z0-9]+', 'https://t.me/foxLauncher_news', s)
    s = s.replace("https://t.me/MojoLauncher", "https://t.me/foxLauncher_news")
    folder = p.parent.name
    label = "Настройки" if folder == "values-ru" else "Settings"
    s = re.sub(r'(<string name="mcl_tab_wiki"[^>]*>).*?(</string>)',
               lambda m: m.group(1) + label + m.group(2), s)
    s = re.sub(r'(<string name="mcl_button_social_media"[^>]*>).*?(</string>)',
               lambda m: m.group(1) + "Telegram" + m.group(2), s)
    s = re.sub(r'(<string name="social_media_invite"[^>]*>).*?(</string>)',
               lambda m: m.group(1) + "https://t.me/foxLauncher_news" + m.group(2), s)
    p.write_text(s, encoding="utf-8")
PY


# Recolor every launcher vector icon to Fox orange. Keep Microsoft/provider logos intact.
python3 - <<'PYICONS'
from pathlib import Path
import re
root = Path("app_mojo/src/main/res")
for p in root.glob("drawable*/*.xml"):
    if p.name.startswith("ic_auth_") or p.name.startswith("ic_launcher"):
        continue
    s = p.read_text(encoding="utf-8")
    if "<vector" not in s:
        continue
    # Vector drawables with explicit white/blue tints otherwise bypass theme accents.
    if re.search(r'android:tint="[^"]+"', s):
        s = re.sub(r'android:tint="[^"]+"', 'android:tint="#FF8A00"', s)
    else:
        s = re.sub(r'(<vector\\b)', r'\\1 android:tint="#FF8A00"', s, count=1)
    p.write_text(s, encoding="utf-8")
PYICONS


# The version dropdown uses ColorDrawable for its black popup background.
SPINNER="app_mojo/src/main/java/com/kdt/mcgui/mcVersionSpinner.java"
if [ -f "$SPINNER" ]; then
  python3 - "$SPINNER" <<'PYIMPORT'
from pathlib import Path
import sys
p = Path(sys.argv[1])
lines = p.read_text(encoding="utf-8").splitlines()
# Remove any previous/malformed copies, then add exactly one valid import.
lines = [line for line in lines if line.strip() not in (
    "import android.graphics.drawable.ColorDrawable;",
    "mport android.graphics.drawable.ColorDrawable;"
)]
package_index = next((i for i, line in enumerate(lines)
                      if line.strip().startswith("package ") and line.strip().endswith(";")), None)
if package_index is None:
    raise SystemExit("Could not locate Java package declaration in mcVersionSpinner.java")
lines.insert(package_index + 1, "")
lines.insert(package_index + 2, "import android.graphics.drawable.ColorDrawable;")
s = "\n".join(lines) + "\n"
needle = "mPopupWindow = new PopupWindow(mListView, MATCH_PARENT, getContext().getResources().getDimensionPixelOffset(R.dimen._184sdp));"
popup_fix = needle + "\n        mPopupWindow.setBackgroundDrawable(new ColorDrawable(0xFF000000));"
if popup_fix not in s:
    if needle not in s:
        raise SystemExit("Could not locate version popup constructor")
    s = s.replace(needle, popup_fix, 1)
p.write_text(s, encoding="utf-8")
PYIMPORT
fi

git add -A
if ! git diff --cached --quiet; then
  git config user.name "github-actions[bot]"
  git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
  git commit -m "Fix FoxLauncher icon and orange-black UI [skip ci]"
  git pull --rebase origin main
  git push origin HEAD:main
fi
