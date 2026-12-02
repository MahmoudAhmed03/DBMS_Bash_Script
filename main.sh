#!/usr/bin/bash

source ~/DBMS-Project/connect_database
source ~/DBMS-Project/drop_database
source ~/DBMS-Project/create_database
source ~/DBMS-Project/list_database

main_menu() {

    while true; do
    	using_database=''
        echo "----------------------------------"
        echo "          Main queries            "
        echo "----------------------------------"
        echo "Enter SQL command: "
        read -r cmd
        
        # split
        cmd=$(echo "$cmd" | tr '[:upper:]' '[:lower:]')
        set -- $cmd

        case $1 in
            create)
                create_database "$cmd"
                ;;
            show)
                list_database "$cmd"
                ;;
            use)
                connecting_database "$cmd"
                using_database=$?
                if [[ using_database -eq 1 ]]
                then
                	set -- $cmd
                	using_database=$2
                else
                	using_database=""
                fi
                ;;
            drop)
                drop_database "$cmd"
                ;;
            exit)
                break
                ;;
            *)
                echo "Unknown command"
                ;;
        esac
    done
}

main_menu
