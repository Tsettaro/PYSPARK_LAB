#!/bin/bash

if ! command -v curl >/dev/null 2>&1; then
    echo "curl not found"
    return -1
fi

if ! command -v unzip >/dev/null 2>&1; then
    echo "unzip not found"
    return -2
fi

curl -L "https://drive.google.com/uc?export=download&id=1RQNZs74Cj4oaZxm1CRfg9TuA-udt3y0_" -o data.zip
unzip data.zip -x "__MACOSX/*" "*.DS_Store" -d ./data
rm data.zip
