#!/bin/bash

declare -rx sgml2xml="/usr/bin/sgml2xml" # AKA osx
declare srcdir="/home/pdenno/moss/x12/ts"

#$sgml2xml -xno-nl-in-tag ${srcdir}/309.htm > ./309.xml
#$sgml2xml -xno-nl-in-tag ${srcdir}/204.htm > ./204.xml
$sgml2xml -xno-nl-in-tag ${srcdir}/315.htm > ./315.xml




