#!/data/data/com.termux/files/usr/bin/bash

REPO_URL=https://github.com/SHLEM666/android-sagemath.git
BRANCH=main
DPKG_OPT=( \
	-o Dpkg::Options::="--force-confdef" \
	-o Dpkg::Options::="--force-confold" \
)

pkg upgrade -y "${DPKG_OPT[@]}"
pkg install git -y "${DPKG_OPT[@]}"

git clone "${REPO_URL}"
cd android-sagemath
git checkout "${BRANCH}"

./install.sh
