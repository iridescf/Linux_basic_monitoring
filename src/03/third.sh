echo "Enter mask (name letters)_DDMMYY"
    read mask
        if [[ ! $mask =~ [a-zA-Z]{1,7}\_[0-9]{6} ]]; then
        echo "Need format (name letters)_DDMMYY)"
        exit 1
    fi
    name_mask="${mask%\_*}"
    date_mask="${mask#*\_}"
    #echo "$name_mask asdfkjl; $date_mask"

    search_mask=""

    for ((i = 0; i < ${#name_mask}; i++)); do
        search_mask+=${name_mask:$i:1}
        search_mask+="*"
    done

    #echo "$search_mask"_"$date_mask"

    #find $path -type d -name "$search_mask\_$date_mask" 2>/dev/null

    while IFS= read -r line; do
        if [[ $line =~ [a-z]\_[0-9]{6}$ ]]; then
            rm -rv "$line"
            echo "$line"
        fi
    done < <(find $path -type d -name "$search_mask\_$date_mask" 2>/dev/null) # как обойти то что кучу всего находит
