#!/bin/bash

#1 буквы дир
#2 буквы фалов
#3 размер файлов в мего
# ./main.sh ab zv.tx 3Mb

START=$(date +%T)
START_SEC=$(date +%s)

let_dir="$1"
let_files="$2"
size_files_check="$3"
size_files=$((${3%Mb} * 1048576))
file_name="${let_files%.*}"
file_format="${let_files#*.}"
name_date=$(date +%d%m%y)
rand_files_max=1000

. args_check.sh

mem_limit=1048576 #998021316 1048576 1033916

. name_maker.sh

num_dir=0 # внимание  тут разное указано в разных мейкерах
fold_count=100
num_dir=0
path="/"
name_maker $fold_count $let_dir 0 dir_name_array
name_maker $rand_files_max $file_name 1 file_name_array
echo "" >log.log
get_free_mem() {
  df / | grep /dev | awk '{print $4}'
} #посмотреть как выглядит в 20.04

while [ $num_dir -lt $fold_count ]; do
    dir_path=$(find $path -type d -writable 2>/dev/null | grep -v -e bin -e sbin -e sys -e mnt/c -e .vscode -e proc -e sda2 -e dev | shuf -n 1) #find / -type d -writable ! -path "/mnt*" ! -path "/bin*" ! -path "/sbin*" ! -path "/sys*" 2>/dev/null
    mkdir "${dir_path}/${dir_name_array[num_dir]}_$name_date"
    if [ $? -eq 0 ]; then
        echo "${dir_path}/${dir_name_array[num_dir]}_$name_date $(date +%d%m%y)" >>log.log
fi
    num_files=0
    file_count=$((1 + $RANDOM % $rand_files_max))
    while [ $num_files -lt $file_count ]; do
        if [[ $(get_free_mem) -le $mem_limit ]]; then
            echo "Error: less than 1gb free space left."
            END=$(date +%T)
            END_SEC=$(date +%s)
            DURATION_TIME=$((END_SEC - START_SEC))
            echo "start at: $START end: $END Duration seconds: $DURATION_TIME"
            echo "start at: $START end: $END Duration seconds: $DURATION_TIME" >>log.log
            exit 1
        fi
        # echo "$(get_free_mem)"
        # echo "${dir_path}"
        fallocate -l "$size_files" "${dir_path}/${dir_name_array[num_dir]}$()_$name_date/${file_name_array[num_files]}_$name_date.$file_format" 2>>/dev/null
        if [ $? -eq 0 ]; then
            echo "${dir_path}/${dir_name_array[num_dir]}$()_$name_date/${file_name_array[num_files]}_$name_date.$file_format $(date +%d%m%y) $((${size_files} / 1048576))Mb" >>log.log
        fi
        num_files=$(($num_files + 1))
       
    done
    num_dir=$(($num_dir + 1))
done

END=$(date +%T)
END_SEC=$(date +%s)
DURATION_TIME=$((END_SEC - START_SEC))
echo "start at: $START end: $END Duration seconds: $DURATION_TIME"
echo "start at: $START end: $END Duration seconds: $DURATION_TIME" >>log.log
