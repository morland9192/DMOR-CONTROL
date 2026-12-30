from pathlib import Path
import re
import shutil

root = Path(__file__).resolve().parents[1]
manifest = root / "android/app/src/main/AndroidManifest.xml"
if not manifest.exists():
    raise SystemExit("AndroidManifest.xml is missing after Flutter platform generation.")

text = manifest.read_text(encoding="utf-8")
text = re.sub(r'android:label="[^"]*"', 'android:label="DMOR CONTROL"', text, count=1)
if 'android.permission.INTERNET' not in text:
    text = re.sub(r'(<manifest[^>]*>)', r'\1\n    <uses-permission android:name="android.permission.INTERNET" />', text, count=1)
if 'android:allowBackup=' not in text:
    text = text.replace('<application', '<application\n        android:allowBackup="false"', 1)
manifest.write_text(text, encoding="utf-8")

# Enforce the package identifier even if Flutter changes its Gradle template syntax.
gradle_files = [root / "android/app/build.gradle.kts", root / "android/app/build.gradle"]
gradle_file = next((item for item in gradle_files if item.is_file()), None)
if gradle_file is None:
    raise SystemExit("Android app Gradle file is missing.")
gradle_text = gradle_file.read_text(encoding="utf-8")
gradle_text, namespace_count = re.subn(
    r'(namespace\s*(?:=)?\s*)["\'][^"\']+["\']',
    r'\1"com.dmor.control"', gradle_text, count=1)
gradle_text, app_id_count = re.subn(
    r'(applicationId\s*(?:=)?\s*)["\'][^"\']+["\']',
    r'\1"com.dmor.control"', gradle_text, count=1)
if namespace_count != 1 or app_id_count != 1:
    raise SystemExit("Could not safely set namespace and applicationId to com.dmor.control.")
gradle_file.write_text(gradle_text, encoding="utf-8")

# Verify that the generated MainActivity has the same Kotlin package and location.
main_activities = list((root / "android/app/src/main/kotlin").rglob("MainActivity.kt"))
if len(main_activities) != 1:
    raise SystemExit("Expected exactly one generated MainActivity.kt.")
activity = main_activities[0]
activity_text = activity.read_text(encoding="utf-8")
activity_text = re.sub(r'^package\s+[^\n]+', 'package com.dmor.control', activity_text, count=1, flags=re.M)
activity.write_text(activity_text, encoding="utf-8")
expected_activity = root / "android/app/src/main/kotlin/com/dmor/control/MainActivity.kt"
if activity != expected_activity:
    expected_activity.parent.mkdir(parents=True, exist_ok=True)
    shutil.move(str(activity), str(expected_activity))

icon_root = root / "tool/android_icons"
res_root = root / "android/app/src/main/res"
for density in ("mipmap-mdpi", "mipmap-hdpi", "mipmap-xhdpi", "mipmap-xxhdpi", "mipmap-xxxhdpi"):
    source = icon_root / density / "ic_launcher.png"
    target_dir = res_root / density
    target_dir.mkdir(parents=True, exist_ok=True)
    if not source.is_file():
        raise SystemExit(f"Missing launcher icon: {source}")
    shutil.copy2(source, target_dir / "ic_launcher.png")

print("Android branding prepared: label=DMOR CONTROL, applicationId/namespace=com.dmor.control")
