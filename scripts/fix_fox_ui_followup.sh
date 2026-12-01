#!/usr/bin/env bash
set -euo pipefail

RES="app_mojo/src/main/res"
PROVIDER="app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceIconProvider.java"
ADAPTER="app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceAdapter.java"
SPINNER="app_mojo/src/main/java/com/kdt/mcgui/mcVersionSpinner.java"

mkdir -p "$RES/drawable-nodpi"
cp "$RES/mipmap-xxxhdpi/ic_launcher.webp" "$RES/drawable-nodpi/foxlauncher_instance_icon.webp"

python3 - <<'PY'
from pathlib import Path
import re

provider = Path("app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceIconProvider.java")
s = provider.read_text()
old = 'sStaticIcons.put("default", R.drawable.ic_mojo_full);'
new = 'sStaticIcons.put("default", R.drawable.foxlauncher_instance_icon);'
if old in s:
    s = s.replace(old, new, 1)
elif new not in s:
    raise SystemExit("Default profile icon mapping not found")
provider.write_text(s)

adapter = Path("app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceAdapter.java")
s = adapter.read_text()
old = 'extendedTextView.setBackgroundColor(ColorUtils.setAlphaComponent(Color.WHITE, 60));'
new = 'extendedTextView.setBackgroundColor(ColorUtils.setAlphaComponent(Color.rgb(255, 138, 0), 72));'
if old in s:
    s = s.replace(old, new, 1)
elif new not in s:
    raise SystemExit("Selected profile highlight not found")
adapter.write_text(s)

spinner = Path("app_mojo/src/main/java/com/kdt/mcgui/mcVersionSpinner.java")
s = spinner.read_text()
if "import android.graphics.drawable.ColorDrawable;" not in s:
    s = s.replace("import android.graphics.drawable.Drawable;\n",
                  "import android.graphics.drawable.Drawable;\nimport android.graphics.drawable.ColorDrawable;\n", 1)
popup_line = "mPopupWindow.setBackgroundDrawable(new ColorDrawable(android.graphics.Color.BLACK));"
if popup_line not in s:
    s = s.replace("mPopupWindow.setElevation(5);",
                  "mPopupWindow.setElevation(5);\n        " + popup_line, 1)
spinner.write_text(s)

for path in [
    Path("app_mojo/src/main/res/layout/fragment_launcher.xml"),
    Path("app_mojo/src/main/res/layout-land/fragment_launcher.xml"),
]:
    if not path.exists():
        continue
    s = path.read_text()
    s = re.sub(r'\s*<View\s+android:id="@\+id/social_divider"[\s\S]*?/>', '', s, count=1)
    s = s.replace('app:layout_constraintEnd_toStartOf="@id/social_divider"',
                  'android:layout_marginEnd="8dp"\n                app:layout_constraintEnd_toStartOf="@id/center_guideline"')
    s = s.replace('app:layout_constraintStart_toEndOf="@id/social_divider"',
                  'android:layout_marginStart="8dp"\n                app:layout_constraintStart_toEndOf="@id/center_guideline"')
    if "social_divider" in s:
        raise SystemExit(f"Stale social divider constraint in {path}")
    path.write_text(s)
PY

git add -A
if ! git diff --cached --quiet; then
  git config user.name "github-actions[bot]"
  git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
  git commit -m "Fix profile icon, popup colors and menu spacing [skip ci]"
  git push origin HEAD:main
fi
