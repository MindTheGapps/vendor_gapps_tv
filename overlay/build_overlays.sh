#!/bin/bash

set -e

GARCH=$1
GOUT=$2
OVERLAY_DIR=${3:-$(dirname "$0")}

APKTOOL=$GAPPS_TOP/build/apktool/apktool_3.0.2.jar
APKSIGNER=$GAPPS_TOP/build/sign/apksigner.jar

APK_KEY_PK8=$GAPPS_TOP/build/sign/testkey.pk8
APK_KEY_PEM=$GAPPS_TOP/build/sign/testkey.x509.pem

cd "$OVERLAY_DIR"

OVERLAYS=$(for dir in $(ls -d */); do echo ${dir%%/}; done)

for OVERLAY in $OVERLAYS; do
    PARTITION=$(grep -Eo "\w+_specific: true" $OVERLAY/Android.bp | sed "s/_specific.*$//")
    OVERLAY_TARGET_DIR="$GOUT/system/$PARTITION/overlay/"
    OVERLAY_TARGET="$OVERLAY_TARGET_DIR/$OVERLAY.apk"
    test -d $OVERLAY_TARGET_DIR || mkdir -p $OVERLAY_TARGET_DIR
    java -Xmx2048m -jar $APKTOOL b $OVERLAY >> $GLOG 2>&1
    # Package file based resources (drawables, colors, ...) as well, as
    # resources.arsc references them by path
    (
        cd $OVERLAY/build/apk
        find . -exec touch -amt 200901010000.00 {} +
        zip -X $OVERLAY_TARGET -n .arsc \
            resources.arsc AndroidManifest.xml \
            $(find res -type f 2>/dev/null | sort)
    ) >> $GLOG 2>&1
    java -Xmx2048m -jar $APKSIGNER sign --key $APK_KEY_PK8 --cert $APK_KEY_PEM $OVERLAY_TARGET
    rm $OVERLAY_TARGET.idsig
done
