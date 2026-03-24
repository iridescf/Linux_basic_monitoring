#!/bin/bash

let_repit_check() {
    str="$1"
    declare -A seen

    for ((i = 0; i < ${#str}; i++)); do
        char="${str:i:1}"
        if [[ -n "${seen[$char]}" ]]; then
            if [[ $2 -eq 0 ]]; then
                echo "Error: enter a string for folder names without repeating characters."
            else
                echo "Error: enter a string for file names without repeating characters."
            fi
            exit 1
        fi
        seen[$char]=1
    done
}

if [[ $# -ne 6 ]]; then
    echo "Error: the script requires 6 parameters."
    exit 1
fi

if [[ ! "$path" =~ ^/ ]]; then
    echo "Error: parameter 1 must be an absolute path."
    exit 1
fi

if [[ ! -d "$path" ]]; then
    echo "Error: parameter 1 is not a directory."
    exit 1
fi

if ! [[ "$fold_count" =~ ^[0-9]+$ ]] || ((fold_count <= 0)); then
    echo "Error: Parameter 2 must be a positive number."
    exit 1
fi

if [[ ! "$let_dir" =~ ^[a-zA-Z]{1,7}$ ]]; then
    echo "Error: Parameter 3 must contain between 1 and 7 letters of the English alphabet."
    exit 1
fi

let_repit_check "$let_dir" 0

if ! [[ "$file_count" =~ ^[0-9]+$ ]] || ((file_count <= 0)); then
    echo "Error: parameter 4 must be a positive number."
    exit 1
fi

if [[ ! "$let_files" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
    echo "Error: parameter 5 should be in the format <letters>.<extension>, where letters are from 1 to 7 characters, extensions are from 1 to 3."
    exit 1
fi

let_repit_check "$file_name" 1

if ! [[ "$size_files_check" =~ ^[0-9]+kb$ ]] || ((${size_files_check%kb} <= 0 || ${size_files_check%kb} > 100)); then
    echo "Error: parameter 6 should be a number in kilobytes (1-100kb)."
    exit 1
fi

if [[ "${#let_dir}" -eq 1 ]] && ((fold_count > 230)); then
    echo "Up to 230 folders can be created and named using a string of letters."
    exit 1
fi

if [[ "${#file_name}" -eq 1 ]] && ((file_count > 230)); then
    echo "Up to 230 files can be created and named using a string of letters."
    exit 1
fi
