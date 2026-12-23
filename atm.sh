#!/bin/bash

pin="1234"
balance=10000
attempts=0
authenticated=false

while (( attempts < 3 )) && [[ $authenticated == false ]]; do
    read -rsp "Enter your ATM PIN: " user_pin 
    echo

    if [[ $user_pin == "$pin" ]]; then
        echo -e "\nLogin Successful!"
        authenticated=true

        while true; do
            echo -e "\n===== ATM MENU ====="
            echo "1. Check Balance"
            echo "2. Withdraw Money"
            echo "3. Deposit Money"
            echo "4. Exit"

            read -rp "Enter your choice: " choice 

            case $choice in
                1)
                    echo "Your balance is: $balance"
                    ;;
                2)
                    read -rp "Enter withdrawal amount: " amount 
                    if valid_amount "$amount" && (( 10#$amount <= balance )); then
                        (( balance -= 10#$amount ))
                        echo "Please collect your money."
                        echo "Remaining balance: $balance"
                    else
                        echo "Invalid amount or insufficient balance."
                    fi
                    ;;
                3)
                    read -rp "Enter deposit amount: " amount 
                    if valid_amount "$amount"; then
                        (( balance += 10#$amount ))
                        echo "Money deposited successfully."
                        echo "New balance: $balance"
                    else
                        echo "Enter a valid amount."
                    fi
                    ;;
                4)
                    echo "Thank you for using our ATM!"
                    break
                    ;;
                *)
                    echo "Invalid choice. Try again."
                    ;;
            esac
        done
    else
        (( attempts++ ))
        echo "Incorrect PIN!"
    fi
done

if [[ $authenticated == false ]]; then
    echo "Your ATM access is blocked!"
fi
