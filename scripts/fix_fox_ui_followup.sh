#!/usr/bin/env bash
set -euo pipefail

RES="app_mojo/src/main/res"
JAVA="app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceIconProvider.java"
ADAPTER="app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceAdapter.java"
SPINNER="app_mojo/src/main/java/com/kdt/mcgui/mcVersionSpinner.java"

# Use the exact FoxLauncher app artwork for the default Minecraft profile icon.
mkdir -p "$RES/drawable-nodpi"
cp "$RES/mipmap-xxxhdpi/ic_launcher.webp" "$RES/drawable-nodpi/foxlauncher_instance_icon.webp"

python3 - <<'PY'
from pathlib import Path
import re

provider = Path("app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceIconProvider.java")
s = provider.read_text()
old = 'sStaticIcons.put("default", R.drawable.ic_mojo_full);'
new = 'sStaticIcons.put("default", R.drawable.foxlauncher_instance_icon);'
if old not in s:
    raise SystemExit("Default profile icon mapping not found")
provider.write_text(s.replace(old, new, 1))

adapter = Path("app_mojo/src/main/java/git/artdeell/mojo/instances/InstanceAdapter.java")
s = adapter.read_text()
old = 'extendedTextView.setBackgroundColor(ColorUtils.setAlphaComponent(Color.WHITE, 60));'
new = 'extendedTextView.setBackgroundColor(ColorUtils.setAlphaComponent(Color.rgb(255, 138, 0), 72));'
if old not in s:
    raise SystemExit("Selected profile highlight not found")
adapter.write_text(s.replace(old, new, 1))

spinner = Path("app_mojo/src/main/java/com/kdt/mcgui/mcVersionSpinner.java")
s = spinner.read_text()
s = s.replace('import android.graphics.drawable.Drawable;\n', 'import android.graphics.drawable.Drawable;\nimport android.graphics.drawable.ColorDrawable;\n')
s = s.replace('mPopupWindow.setElevation(5);', 'mPopupWindow.setElevation(5);\n        mPopupWindow.setBackgroundDrawable(new ColorDrawable(android.graphics.Color.BLACK));')
spinner.write_text(s)

for path in [
    Path("app_mojo/src/main/res/layout/fragment_launcher.xml"),
    Path("app_mojo/src/main/res/layout-land/fragment_launcher.xml"),
]:
    s = path.read_text()
    # Remove the center divider and give each top-row action a clean gap.
    s = re.sub(r'\s*<View\s+android:id="@\+id/social_divider"[\s\S]*?/>', '', s, count=1)
    s = s.replace('app:layout_constraintEnd_toStartOf="@id/social_divider"',
                  'android:layout_marginEnd="8dp"\n\t\t\t\tapp:layout_constraintEnd_toStartOf="@id/center_guideline"')
    s = s.replace('app:layout_constraintStart_toEndOf="@id/social_divider"',
                  'android:layout_marginStart="8dp"\n\t\t\t\tapp:layout_constraintStart_toEndOf="@id/center_guideline"')
    # Landscape uses the same constraints with different indentation.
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
