#!/bin/bash

packages=(
com.sec.android.emergencylauncher
com.samsung.safetyinformation
com.samsung.android.emergency
com.sec.android.app.safetyassurance
)

for pkg in "${packages[@]}"
do
    echo "[+] Disabling $pkg"
    adb shell pm disable-user --user 0 "$pkg"
done
