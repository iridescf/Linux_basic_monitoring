#!/bin/bash

. check_arg.sh

path="../04/log_?.log"

mode=$1
i=1

if [[ -e "../04/log_1.log" ]]; then
        if [[ mode -eq 1 ]]; then
            sort -k 7 $path | nl
        elif [[ $mode -eq 2 ]]; then
            awk '!seen[$1]++ {print $1}' $path | nl
        elif [[ $mode -eq 3 ]]; then
            awk '$7 >= 400{ print $0}' $path | nl
        elif [[ $mode -eq 4 ]]; then
            awk '$7 >= 400{ print $0}' $path | awk '!seen[$1]++ {print $1}' | nl
        fi
else
    echo "Need log files"
fi

