#!/bin/bash

declare -rx sgml2xml="/usr/bin/sgml2xml" # AKA osx
declare dir="/home/pdenno/moss/x12/de/"
declare newname

for file in `ls ${dir}*.htm`  ; do
    newname=${file#$dir}
    newname=${newname//%htm/xml}
    #$sgml2xml -xno-nl-in-tag $file > ./$newname
    #tidy --markup n --wrap 0 --output-xml y --output-file ./$newname $file
    html2xhtml $file -b 0 -o ./$newname
done
