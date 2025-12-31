#!/bin/bash

for file in ~/git/bash-profile/.*; do
    if [[ -f "$file" ]]; then
        base=$(basename "$file") 
        if [[ -f ~/"$base" ]] || [[ -L ~/"$base" ]]; then
            rm ~/"$base"
        fi
        ln -s git/bash-profile/$base ~/
    fi
done

if [[ ! -d ~/.history ]]; then
    mkdir ~/.history
fi

other=(
    ".config/micro/settings.json"
)
for file in "${other[@]}"; do
    dir=$(dirname "$file")
    if [[ ! -d ~/"$dir" ]]; then
        mkdir -p ~/"$dir"
    fi
    if [[ -f ~/"$file" ]] || [[ -L ~/"$file" ]]; then
        rm ~/"$file"
    fi
    ln -s $HOME/git/bash-profile/$file ~/$file
done
