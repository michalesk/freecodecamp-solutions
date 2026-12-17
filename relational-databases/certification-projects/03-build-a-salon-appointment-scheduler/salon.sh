#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --tuples-only --quiet --no-align -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

MAIN_MENU() {
  # create a list of services
  SERVICES=$($PSQL "SELECT * FROM services")
  echo "$SERVICES" | while IFS="|" read SERVICE_ID SERVICE_NAME
  do
    #echo "$(echo "$SERVICE_ID) $SERVICE_NAME" | sed -E 's/ |//g')"
    echo "$SERVICE_ID) $SERVICE_NAME"
  done

  read SERVICE_ID_SELECTED
  SERVICE_ERROR=$(echo "\nI could not find that service. What would you like today?")

  # if selected service is not a number
  if [[ ! $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then
    echo -e "$SERVICE_ERROR"
    MAIN_MENU
  else
    SERVICE_ID_SELECTED_CHECK=$($PSQL "SELECT service_id FROM services WHERE service_id = $SERVICE_ID_SELECTED")

    # check if selected service exists
    if [[ -z $SERVICE_ID_SELECTED_CHECK ]]
    # if does not exist
    then
      echo -e "$SERVICE_ERROR"
      MAIN_MENU
    
    # if exists
    else
      SERVICE_ID_SELECTED_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
      echo -e "\nWhat's your phone number?"
      read CUSTOMER_PHONE

      # check if number exists
      CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
      echo "customer name is $CUSTOMER_NAME"

      # if customer does not exists
      if [[ -z $CUSTOMER_NAME ]]
      then
        # ask fore name
        echo -e "\nI don't have a record for that phone number, what's your name?"
        read CUSTOMER_NAME

        #insert new customer
        INSERT_NEW_CUSTOMER=$($PSQL "INSERT INTO customers(name, phone) VALUES ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
      fi
        # ask for time
        echo -e "\nWhat time would you like your $SERVICE_ID_SELECTED_NAME, $CUSTOMER_NAME?"
        read SERVICE_TIME

        # get customer_id
        CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE name = '$CUSTOMER_NAME'")

        #insert data into appointments table
        INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
        echo -e "\nI have put you down for a $SERVICE_ID_SELECTED_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
    fi
  fi
}

  
MAIN_MENU