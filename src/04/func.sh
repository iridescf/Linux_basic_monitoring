#!/bin/bash

randmize() {
    local arrasd=("$@")
    local return=${arrasd[$(($RANDOM % ${#arrasd[*]}))]}
    echo "${return}"
}

ip_gen() {
    local ip_1=$(shuf -i 128-131 -n1) # $(($RANDOM % 64 + 128)) 128-191
    local ip_2=$(($RANDOM % 10 + 140)) #255
    local ip_3=$(($RANDOM % 22 + 87)) #254
    local ip_4=$(($RANDOM % 40 + 214)) #255

    # local ip_2=$(($RANDOM % 254))
    # local ip_3=$(($RANDOM % 255))
    # local ip_4=$(($RANDOM % 255))
    echo "${ip_1}.${ip_2}.${ip_3}.${ip_4}"
}

time_gen() {
    local hour=$((($1) / 3600))
    local min=$((($1 % 3600) / 60))
    local sec=$((($1 % 3600) - ($min * 60)))
    echo "$(printf "%02d" "$hour"):$(printf "%02d" "$min"):$(printf "%02d" "$sec")"
}