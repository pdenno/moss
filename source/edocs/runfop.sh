#!/bin/sh

declare -rx fop="/local/fop/current/fop" # Apache FOP

#$fop ./moss-invoice-final.xml -pdf ./invoice.pdf
$fop ./wid1.xml -pdf ./invoice.pdf