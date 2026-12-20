#!/bin/sh
set -e

fvm flutter pub get

exec fvm dart run build_runner build
