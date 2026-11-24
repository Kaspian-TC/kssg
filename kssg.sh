#!/bin/sh 
err_msg() {
	echo 2>&1 "[ERROR]" $@
}

main() {
	# check args == 2
	test "$#" -ne 2 && err_msg "Needs 2 args!" && exit 1
	SRC=$1
	DST=$2
	# check if source exists
	test ! -d $SRC && err_msg "Source directory doesn't exist" && exit 1
	# create destination
	mkdir -p $DST 
}

main "${@}" 
