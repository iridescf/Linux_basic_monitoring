#!/bin/bash


if [[ $# -ne 1 ]]; then
    echo "Error: the script requires 1 parameters."
    exit 1
fi


if [[ ! "$1" =~ ^[1-3]{1}$ ]]; then
    echo "Error: Parameter 1 1-3."
    exit 1
fi

