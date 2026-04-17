while true
do
        echo "1. Add student"
        echo "2. show students"
        echo "3. search students"
        echo "4. exit"
        read s
    if [ $s -eq 1 ]
    then
        echo "enter name"
        read n
        echo "enter age"
        read y
        if [ $y -lt 18 ]
        then
                echo "student is minor (not saved)"
	else
		echo "$n -$y" >> students.txt

        fi

    elif [ $s -eq 2 ];
    then
            cat students.txt

    elif [ $s -eq 3 ];
    then
            echo "name"
            read search
            if grep -i $search students.txt
	    then
                    echo "student found"
            else
                    echo "not found"
            fi
    elif [ $s -eq 4 ];
    then
            echo "by"
            break
    else
            echo "invalid choice"
    fi

done

