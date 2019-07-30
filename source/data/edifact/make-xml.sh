#!/bin/bash

declare -rx sgml2xml="/usr/bin/sgml2xml" # AKA osx
declare srcdir="/home/pdenno/moss/edifact/trmd/"

#$sgml2xml -xno-nl-in-tag $srcdir/cuscar_c.htm > ./cuscar.xml
#$sgml2xml -xno-nl-in-tag $srcdir/cusdec_c.htm > ./cusdec.xml
#$sgml2xml -xno-nl-in-tag $srcdir/delfor_c.htm > ./delfor.xml
#$sgml2xml -xno-nl-in-tag $srcdir/deljit_c.htm > ./deljit.xml
#$sgml2xml -xno-nl-in-tag $srcdir/desadv_c.htm > ./desadv.xml
#$sgml2xml -xno-nl-in-tag $srcdir/invoic_c.htm > ./invoic.xml
#$sgml2xml -xno-nl-in-tag $srcdir/orders_c.htm > ./orders.xml
#$sgml2xml -xno-nl-in-tag $srcdir/recadv_c.htm > ./recadv.xml
#$sgml2xml -xno-nl-in-tag $srcdir/remadv_c.htm > ./remadv.xml
#$sgml2xml -xno-nl-in-tag $srcdir/iftmbf_c.htm > ./iftmbf.xml

#$sgml2xml -xno-nl-in-tag $srcdir/iftsta_c.htm > ./iftsta.xml
#$sgml2xml -xno-nl-in-tag $srcdir/coarri_c.htm > ./coarri.xml
#$sgml2xml -xno-nl-in-tag $srcdir/ifcsum_c.htm > ./ifcsum.xml
#$sgml2xml -xno-nl-in-tag $srcdir/cusres_c.htm > ./cusres.xml

#$sgml2xml -xno-nl-in-tag $srcdir/iftmbc_c.htm > ./iftmbc.xml
#$sgml2xml -xno-nl-in-tag $srcdir/iftmin_c.htm > ./iftmin.xml

#$sgml2xml -xno-nl-in-tag $srcdir/iftmcs_c.htm > ./iftmcs.xml

#$sgml2xml -xno-nl-in-tag $srcdir/codeco_c.htm > ./codeco.xml
#$sgml2xml -xno-nl-in-tag $srcdir/iftman_c.htm > ./iftman.xml
$sgml2xml -xno-nl-in-tag $srcdir/iftmbp_c.htm > ./iftmbp.xml




