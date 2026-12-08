#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n\nWelcome to My Salon, how can I help you?\n"

MAIN_MENU() {
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

# display numbered list of services
echo -e "1) cut\n2) color\n3) perm\n4) style\n5) trim\n"
read SERVICE_ID_SELECTED
case $SERVICE_ID_SELECTED in
    1) BOOK_MENU ;;
    2) BOOK_MENU ;;
    3) BOOK_MENU ;;
    4) BOOK_MENU ;;
    5) BOOK_MENU ;;
    *) MAIN_MENU "I could not find that service. What would you like today?" ;;
  esac
}

MAIN_MENU 

BOOK_MENU() {
  # get customer's phone number
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  #check phone number against customers table
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = $CUSTOMER_PHONE")
  # if customer's number doesn't exist 
  if [[ -z $CUSTOMER_NAME ]]
    then
      # get new customer name
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME

      # insert new customer
      INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')") 
  fi

  # get customer_id
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE name = $CUSTOMER_NAME")
  
  #check time
  echo -e "\nWhat time would you like your $SERVICE_ID_SELECTED, $CUSTOMER_NAME?\n"
  READ SERVICE_TIME
  echo -e "\n$SERVICE_TIME"

  #insert booking into appointments
  INSERT_BOOKING=$($PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, $SERVICE_TIME)")
  echo -e "\nI have put you down for a $SERVICE_ID_SELECTED at $SERVICE_TIME, $CUSTOMER_NAME.\n"
}
