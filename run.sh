#!/usr/bin/env sh
# Compile and run the Blood Bank Management System (macOS / Linux / Git Bash)
set -e
cd "$(dirname "$0")"
SEP=":"; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) SEP=";";; esac
rm -rf build/classes && mkdir -p build/classes
find src -name "*.java" > build/sources.txt
javac -encoding UTF-8 -nowarn -d build/classes -cp "lib/*" @build/sources.txt
cp src/*.png src/*.PNG build/classes/ 2>/dev/null || true
java -cp "build/classes${SEP}lib/*" login
