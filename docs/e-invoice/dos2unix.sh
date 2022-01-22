#!/bin/bash


cd /home/pdenno/moss/e-invoice/
for file in `find . -name \*.xsd`; do
    echo "Converting $file"
    dos2unix $file
done