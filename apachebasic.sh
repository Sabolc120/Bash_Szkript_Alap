#!/bin/bash

sudo apt-get update && sudo apt-get install -y apache2 unzip

sudo systemctl start apache2
sudo systemctl enable apache2

mkdir -p /tmp/webfile
cd /tmp/webfile

wget https://www.tooplate.com/zip-templates/2150_living_parallax.zip
unzip 2150_living_parallax.zip
sudo cp -r 2150_living_parallax/* /var/www/html

sudo systemctl restart apache2
 
rm -rf /tmp/webfile
