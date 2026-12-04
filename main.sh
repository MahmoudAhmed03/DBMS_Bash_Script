#!/usr/bin/bash

source ~/DBMS-Project/connect_database
source ~/DBMS-Project/drop_database
source ~/DBMS-Project/create_database
source ~/DBMS-Project/list_database
source ~/DBMS-Project/create_table.sh
source ~/DBMS-Project/select_table

main_menu() {

    using_database=""
    while true; do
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
                case $2 in
                    database)
                        create_database "$cmd"
                        ;;
                    table)
                        if [[ -z $using_database ]]
                        then
                            echo "You must connect to a database first"
                        else
                            create_table "$using_database" "$cmd"
                        fi
                        ;;
                    *)
                        echo "Invalid syntax"
                        ;;
                esac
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
            select)
                if [[ -z $using_database ]]
                then
                	echo "You must connect to a database first"
                else
                	select_table "$using_database" "$cmd"
                fi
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
