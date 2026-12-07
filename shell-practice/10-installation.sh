#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]
then 
    echo "please run the script with root access."
    exit 1 # manually exits if error come
else 
    echo "you are super user"
fi

dnf install mysql -y

if [ $? -ne 0 ]
then
    echo "Installation of mysql.....  FAILURE...."
    exit 1
else
     echo "Installation of mysql...SUCCESS...."    

