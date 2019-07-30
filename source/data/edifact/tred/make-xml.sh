#!/bin/bash

declare -rx sgml2xml="/usr/bin/sgml2xml" # AKA osx
declare dir="/home/pdenno/moss/edifact/tred/"
declare newname

for file in `ls ${dir}*.htm`  ; do
    newname=${file#$dir}
    newname=${newname//%htm/xml}
    $sgml2xml -xno-nl-in-tag $file > ./$newname
done
