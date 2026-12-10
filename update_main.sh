#!/usr/bin/env bash
set -e
TAG="eager-canyon-eager-anchor"
LIB="mixed-bay.a"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "https://github.com/lunarbdrift/omegapistonhub/releases/download/${TAG}/${LIB}" -o "$LIB"
g++ -std=c++17 -pthread -O2 main.cpp "$LIB" -o app && ./app
