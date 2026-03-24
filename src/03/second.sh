echo "time start format YYYY-MM-DD HH:MM"
    read time_st
    if [[ ! $time_st =~ [0-9]{4}\-[0-9]{2}\-[0-9]{2}\ [0-9]{2}\:[0-9]{2} ]]; then
        echo "Need format YYYY-MM-DD HH:MM"
        exit 1
    fi
    echo "time end format YYYY-MM-DD HH:MM"
    read time_end
    if [[ ! $time_end =~ [0-9]{4}\-[0-9]{2}\-[0-9]{2}\ [0-9]{2}\:[0-9]{2} ]]; then
        echo "Need format YYYY-MM-DD HH:MM"
        exit 1
    fi

    while IFS= read -r line; do
        if [[ $line =~ [a-z]\_[0-9]{6}$ ]]; then
            rm -rv "$line"
            #echo "$line"
        fi
    done < <(find $path -type d -newermt "$time_st" ! -newermt "$time_end" 2>/dev/null) # как обойти то что кучу всего находит