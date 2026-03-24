#!/bin/bash

name_maker() {
local dir_count=$1 # 2 арг
local let_dir=$2     # 3 арг
local dir_or_file=$3
local return_name_arr=$4


local counter=0
local count_string=0

local i=0

local num_let=${#let_dir}

local limit=0

if [ $num_let -eq 1 ] && [ $dir_or_file -eq 0 ]; then
    limit=244
elif [ $num_let -eq 1 ] && [ $dir_or_file -eq 1 ]; then
    limit=240
elif [ $num_let -ne 1 ] && [ $dir_or_file -eq 0 ]; then
    limit=248
elif [ $num_let -ne 1 ] && [ $dir_or_file -eq 1 ]; then
    limit=244
fi

case "${num_let}" in

1 | 2)
    local limit_1=$limit
    local limit_all=$limit_1
    ;;

3)
    local limit_1=$limit
    local limit_2=$((limit + 1))
    local limit_all=$limit_2
    ;;

4)
    local limit_1=$limit
    local limit_2=$((limit + 1))
    local limit_3=$((limit + 2))
    local limit_all=$limit_3
    ;;
5)
    local limit_1=$limit 
    local limit_2=$((limit + 1))
    local limit_3=$((limit + 2))
    local limit_4=$((limit + 3))
    local limit_all=$limit_4
    ;;
6)
    local limit_1=$limit 
    local limit_2=$((limit + 1))
    local limit_3=$((limit + 2))
    local limit_4=$((limit + 3))
    local limit_5=$((limit + 4))
    local limit_all=$limit_5
    ;;
7)
    local limit_1=$limit 
    local limit_2=$((limit + 1))
    local limit_3=$((limit + 2))
    local limit_4=$((limit + 3))
    local limit_5=$((limit + 4))
    local limit_6=$((limit + 5))
    local limit_all=$limit_6
    ;;

esac

local let_=("${let_dir:0:1}" "${let_dir:1:1}" "${let_dir:2:1}" "${let_dir:3:1}" "${let_dir:4:1}" "${let_dir:5:1}" "${let_dir:6:1}")
local name_=("${let_dir:0:1}" "${let_dir:1:1}" "${let_dir:2:1}" "${let_dir:3:1}" "${let_dir:4:1}" "${let_dir:5:1}" "${let_dir:6:1}")

while [[ "${let_[i]}" =~ ^[a-zA-Z]$ ]]; do
    ((i++))
done

local last_letter=0
local last_letter=$((i - 1))
i=$last_letter

while [[ $counter -ne $dir_count ]] && [[ ${#string_new_name} -le $limit_all ]]; do
    string_new_name="${name_[0]}${name_[1]}${name_[2]}${name_[3]}${name_[4]}${name_[5]}${name_[6]}"
    ((count_string++))
   
    if [ ${#string_new_name} -ge ${num_let} ] && [ ${#string_new_name} -ge 4 ] && [[ ${#string_new_name} -le $limit ]]; then #[ ${#string_new_name} -ge ${num_let} ] && [ ${#string_new_name} -ge 4 ] && [[ $counter -le $dir_count ]] && [[ ${#string_new_name} -le $limit ]];
        array_dir_names[counter]="$string_new_name"
        ((counter++))
    fi
    name_[i]+=${let_[i]}
    if [[ ${#string_new_name} -eq $limit_1 ]] && [ ${num_let} -ge 2 ]; then
       
        name_[i - 1]+=${let_[i - 1]}
        name_[i]=${let_[i]}
        
    fi
    if [[ ${#string_new_name} -eq $limit_2 ]] && [${num_let} -ge 3 ]; then
        
        name_[i - 2]+=${let_[i - 2]}
        name_[i - 1]=${let_[i - 1]}
        name_[i]=${let_[i]}
    fi
    if [[ ${#string_new_name} -eq $limit_3 ]] && [${num_let} -ge 4 ]; then
        
        name_[i - 3]+=${let_[i - 3]}
        name_[i - 2]=${let_[i - 2]}
        name_[i - 1]=${let_[i - 1]}
        name_[i]=${let_[i]}
    fi
    if [[ ${#string_new_name} -eq $limit_4 ]] && [${num_let} -ge 5 ]; then
        
        name_[i - 4]+=${let_[i - 4]}
        name_[i - 3]=${let_[i - 3]}
        name_[i - 2]=${let_[i - 2]}
        name_[i - 1]=${let_[i - 1]}
        name_[i]=${let_[i]}
    fi
    if [[ ${#string_new_name} -eq $limit_5 ]] && [${num_let} -ge 6 ]; then
      
        name_[i - 5]+=${let_[i - 5]}
        name_[i - 4]=${let_[i - 4]}
        name_[i - 3]=${let_[i - 3]}
        name_[i - 2]=${let_[i - 2]}
        name_[i - 1]=${let_[i - 1]}
        name_[i]=${let_[i]}
    fi
    if [[ ${#string_new_name} -eq $limit_6 ]] && [${num_let} -ge 7 ]; then
        
        name_[i - 6]+=${let_[i - 6]}
        name_[i - 5]=${let_[i - 5]}
        name_[i - 4]=${let_[i - 4]}
        name_[i - 3]=${let_[i - 3]}
        name_[i - 2]=${let_[i - 2]}
        name_[i - 1]=${let_[i - 1]}
        name_[i]=${let_[i]}
    fi
done

eval "$return_name_arr=(${array_dir_names[@]})"
}


