#!/usr/bin/env bash
# Aplica logo, abertura, número da versão e trava a tela em pé no projeto Android gerado.
set -euo pipefail
N=${1:-1}
RES=android/app/src/main/res
rm -rf "$RES/mipmap-anydpi-v26"
for d in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  cp "icons/ic_launcher-$d.png" "$RES/mipmap-$d/ic_launcher.png"
  cp "icons/ic_launcher_round-$d.png" "$RES/mipmap-$d/ic_launcher_round.png"
  rm -f "$RES/mipmap-$d/ic_launcher_foreground.png"
done
find "$RES" -name splash.png -exec cp icons/splash.png {} \;
sed -i "s/versionCode 1\b/versionCode $N/; s/versionName \"1.0\"/versionName \"1.$N\"/" android/app/build.gradle
sed -i '0,/<activity/s//<activity\n            android:screenOrientation="portrait"/' android/app/src/main/AndroidManifest.xml
grep -q "versionCode $N" android/app/build.gradle
grep -q 'screenOrientation="portrait"' android/app/src/main/AndroidManifest.xml

# Assina sempre com a mesma chave, para uma versão nova instalar por cima da antiga
cat >> android/app/build.gradle <<'G'

android {
    signingConfigs {
        debug {
            storeFile file("../../icons/debug.keystore")
            storePassword "android"
            keyAlias "androiddebugkey"
            keyPassword "android"
        }
    }
}
G
