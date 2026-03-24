#!/bin/bash

#1 режим
#

. args_check.sh

path="/"

if [[ $1 -eq 1 ]]; then
    . first.sh
elif [[ $1 -eq 2 ]]; then
    . second.sh
elif [[ $1 -eq 3 ]]; then
    . third.sh
else
    echo "Need parametr 1-3"
fi
