#!/bin/bash

packages=(
com.google.android.safetycore
com.sec.android.emergencylauncher
com.samsung.safetyinformation
com.google.android.safetycenter.resources
com.samsung.android.emergency
com.sec.android.app.safetyassurance
)

for pkg in "${packages[@]}"
do
    echo "[+] Re-enabling $pkg"
    adb shell pm enable --user 0 "$pkg"
done
