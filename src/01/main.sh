
#!/bin/bash

#1 путь
#2 кол-во диркекторий
#3 буквы названия директорий
#4 кол-во файлов
#5 буквы названия директорий и формата
#6 размер файлов
# ./main.sh /home/philipp/s21/test 2 ab 5 zv.tx 3kb

path="$1"
fold_count="$2"
let_dir="$3"
file_count="$4"
let_files="$5"
size_files_check="$6"
file_name="${let_files%.*}"
file_format="${let_files#*.}"
name_date=$(date +%d%m%y)

. args_check.sh 

size_files=$((${6%kb} * 1024))
mem_limit=1048576 #998021316 1048576

. name_maker.sh

num_dir=0 # внимание  тут разное указано в разных мейкерах

name_maker $fold_count $let_dir 0 dir_name_array
name_maker $file_count $file_name 1 file_name_array
echo "" >>log.log
get_free_mem() {
  df / | grep /dev | awk '{print $4}'
}
while [ $num_dir -lt $fold_count ]; do

    mkdir "$path/${dir_name_array[num_dir]}_$name_date"
    if [ $? -eq 0 ]; then
        echo "$path/${dir_name_array[num_dir]}_$name_date $(date +%d%m%y)" >>log.log
    fi
    num_files=0
    while [ $num_files -lt $file_count ]; do
        if [ $(get_free_mem) -le $mem_limit ]; then
            echo "Error: less than 1gb free space left."
            exit 1
        fi

        fallocate -l "$size_files" "$path/${dir_name_array[num_dir]}$()_$name_date/${file_name_array[num_files]}_$name_date.$file_format"
        if [ $? -eq 0 ]; then
            echo "$path/${dir_name_array[num_dir]}$()_$name_date/${file_name_array[num_files]}_$name_date.$file_format $(date +%d%m%y) $((${size_files} / 1024))kb" >>log.log
        fi
        num_files=$(($num_files + 1))
    done

    num_dir=$(($num_dir + 1))
done
