#!/usr/bin/sh
if [ "$#" -ne 1 ]; then
    echo $'HELP:\nconfigure: configure the CMake build files\nbuild: Build the application\nrun: Run the application'
    exit 0
fi
if [ "$1" == "help" ]; then 
    echo $'HELP:\nconfigure: configure the CMake build files\nbuild: Build the application\nrun: Run the application'
    exit 0
fi

opt=$1
case $opt in
    "configure") 
        echo "Configuring..."
        cmake -B build
        ;;
    "build")
        echo "Building..."
        cmake --build build
        ;;
    "run")
    if [ -f "build/ogl" ]; then
        cd build && ./ogl
    else
        echo "File not built, running build..."
        cmake --build build
        cd build && ./ogl
    fi        
    ;;
esac
