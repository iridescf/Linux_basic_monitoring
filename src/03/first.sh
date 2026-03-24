if [[ -e "../02/log.log" ]]; then
        while IFS= read -r line; do
            if [[ $line == "/"* ]] && [[ $line != *Mb ]]; then
                line=$(echo "$line" | awk '{print $1}')
                #echo "$line"
                rm -rv "$line"
            fi
        done <../02/log.log
    else
        echo "need log file"
    fi