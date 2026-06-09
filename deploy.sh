#!/bin/bash

# مشخصات مخزن گیت‌هاب و تعداد پروژه
GH_REPO="SeyedRezaNabavi/v2rei-core"
TOTAL_SERVERS=100
NAME_PREFIX="v2rei-node"

for i in $(seq 1 $TOTAL_SERVERS)
do
    PROJECT_NAME="${NAME_PREFIX}-${i}"
    echo "Creating Railway Project: $PROJECT_NAME"
    
    # ساخت پروژه با استفاده از توکنی که در پنل ریل‌وی ست می‌کنید
    PROJECT_ID=$(railway init --name "$PROJECT_NAME" --silent)
    
    # متصل کردن مستقیم به گیت‌هاب
    railway link $PROJECT_ID
    railway service add --repo $GH_REPO --branch main
    
    rm -rf .railway
    echo "Project $PROJECT_NAME connected to GitHub."
    echo "----------------------------------------"
done
