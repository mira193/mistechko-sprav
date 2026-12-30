import os
import shutil

# 1. Copy google-services.json
shutil.copy("firebase_config/google-services.json", "android/app/google-services.json")

# 2. Copy native widget files & fix MainActivity package
kt_dir = "android/app/src/main/kotlin/com/mistechko/sprav"
os.makedirs(kt_dir, exist_ok=True)
shutil.copy("widget_files/MistechkoWidgetProvider.kt", os.path.join(kt_dir, "MistechkoWidgetProvider.kt"))

main_activity_code = """package com.mistechko.sprav

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity()
"""
with open(os.path.join(kt_dir, "MainActivity.kt"), "w", encoding="utf-8") as f:
    f.write(main_activity_code)

old_kt_dir = "android/app/src/main/kotlin/com/mistechko/mistechko_sprav"
if os.path.exists(old_kt_dir):
    shutil.rmtree(old_kt_dir)

os.makedirs("android/app/src/main/res/layout", exist_ok=True)
shutil.copy("widget_files/widget_layout.xml", "android/app/src/main/res/layout/widget_layout.xml")

os.makedirs("android/app/src/main/res/xml", exist_ok=True)
shutil.copy("widget_files/mistechko_widget_info.xml", "android/app/src/main/res/xml/mistechko_widget_info.xml")

# 3. Register Google Services plugin in settings.gradle(.kts)
for settings_path in ["android/settings.gradle.kts", "android/settings.gradle"]:
    if os.path.exists(settings_path):
        with open(settings_path, "r", encoding="utf-8") as f:
            txt = f.read()
        if "com.google.gms.google-services" not in txt:
            plugin_line = '    id("com.google.gms.google-services") version "4.4.2" apply false\n' if settings_path.endswith(".kts") else '    id "com.google.gms.google-services" version "4.4.2" apply false\n'
            txt = txt.replace("plugins {\n", "plugins {\n" + plugin_line, 1)
            with open(settings_path, "w", encoding="utf-8") as f:
                f.write(txt)

# 4. Apply Google Services plugin, set applicationId, and disable R8 shrinking
for gradle_path in ["android/app/build.gradle.kts", "android/app/build.gradle"]:
    if os.path.exists(gradle_path):
        with open(gradle_path, "r", encoding="utf-8") as f:
            txt = f.read()
        if "com.google.gms.google-services" not in txt:
            plugin_line = '    id("com.google.gms.google-services")\n' if gradle_path.endswith(".kts") else '    id "com.google.gms.google-services"\n'
            txt = txt.replace("plugins {\n", "plugins {\n" + plugin_line, 1)
        txt = txt.replace("com.mistechko.mistechko_sprav", "com.mistechko.sprav")
        txt = txt.replace("minSdk = flutter.minSdkVersion", "minSdk = 23")
        txt = txt.replace("minSdkVersion flutter.minSdkVersion", "minSdkVersion 23")

        if gradle_path.endswith(".kts"):
            if "isMinifyEnabled" not in txt:
                txt = txt.replace(
                    "release {\n",
                    "release {\n            isMinifyEnabled = false\n            isShrinkResources = false\n",
                    1,
                )
        else:
            if "minifyEnabled" not in txt:
                txt = txt.replace(
                    "release {\n",
                    "release {\n            minifyEnabled false\n            shrinkResources false\n",
                    1,
                )

        with open(gradle_path, "w", encoding="utf-8") as f:
            f.write(txt)

# 5. Update AndroidManifest.xml (INTERNET permission, disable Impeller, register widget)
manifest_path = "android/app/src/main/AndroidManifest.xml"
with open(manifest_path, "r", encoding="utf-8") as f:
    manifest = f.read()

if "android.permission.INTERNET" not in manifest:
    manifest = manifest.replace(
        "<application",
        '    <uses-permission android:name="android.permission.INTERNET"/>\n    <application',
        1,
    )

impeller_meta = """
        <meta-data
            android:name="io.flutter.embedding.android.EnableImpeller"
            android:value="false" />"""

if "EnableImpeller" not in manifest:
    manifest = manifest.replace("</application>", impeller_meta + "\n    </application>", 1)

receiver_xml = """
        <receiver
            android:name=".MistechkoWidgetProvider"
            android:exported="true">
            <intent-filter>
                <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
            </intent-filter>
            <meta-data
                android:name="android.appwidget.provider"
                android:resource="@xml/mistechko_widget_info" />
        </receiver>
    </application>"""

if "MistechkoWidgetProvider" not in manifest:
    manifest = manifest.replace("</application>", receiver_xml, 1)

with open(manifest_path, "w", encoding="utf-8") as f:
    f.write(manifest)

print("Android configuration complete!")
