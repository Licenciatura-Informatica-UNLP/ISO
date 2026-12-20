#!/bin/bash

dir=$(find / -type d -name "X" -print -quit 2>/dev/null)

if [ -z "$dir" ]; then
    echo "No se encontró el directorio X."
    exit 1
fi

if [ ! -d "$HOME/bin" ]; then
    mkdir "$HOME/bin"
fi

cant=0
archivos=("$dir"/*)
for archivo in "${archivos[@]}"; do
    if [ -f "$archivo" ] && [ -x "$archivo" ]; then
        mv "$archivo" "$HOME/bin/"
        echo "Se movió el archivo: ${archivo##*/}"
        ((cant++))
    fi
done

if [ "$cant" -eq 0 ]; then
    echo "No se movió ningún archivo."
else
    echo "Se movieron: $cant archivos."
fi