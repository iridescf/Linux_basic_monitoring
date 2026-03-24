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

if [[ $# -ne 3 ]]; then
    echo "Error: the script requires 3 parameters."
    exit 1
fi


if [[ ! "$let_dir" =~ ^[a-zA-Z]{1,7}$ ]]; then
    echo "Error: Parameter 1 must contain between 1 and 7 letters of the English alphabet."
    exit 1
fi

let_repit_check "$let_dir" 0


if [[ ! "$let_files" =~ ^[a-zA-Z]{1,7}\.[a-zA-Z]{1,3}$ ]]; then
    echo "Error: parameter 2 should be in the format letters.extension, where letters are from 1 to 7 characters, extensions are from 1 to 3."
    exit 1
fi

let_repit_check "$file_name" 1

if ! [[ "$size_files_check" =~ ^[0-9]+Mb$ ]] || ((${size_files_check%Mb} <= 0 || ${size_files_check%Mb} > 100)); then
    echo "Error: parameter 3 should be a number in megabytes (1-100Mb)."
    exit 1
fi

if [[ "${#file_name}" -eq 1 ]]; then
    echo "Up to 230 files can be created and named using a string of letters."
    rand_files_max=230
fi
