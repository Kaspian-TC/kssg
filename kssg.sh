#!/bin/sh 
err_msg() {
	echo 2>&1 "[ERROR]" $@
}

md_to_html() {
	lowdown
}
generate_md() {
	local filename=$1
	echo "filename" $1
	md_to_html < "$SRC/$filename" > "$DST/${filename%.md}.html"

}
main() {
	# check args == 2
	test "$#" -ne 2 && err_msg "Needs 2 args!" && exit 1
	# get source and destination (only global vars)
	SRC=$1
	DST=$2
	# check if source exists
	test ! -d $SRC && err_msg "Source directory doesn't exist" && exit 1
	# create destination if it doesn't exist
	mkdir -p $DST 
	local src_file_list=$(ls $SRC)
	# check file list isn't empty
	test -z "$src_file_list" && err_msg "No files in source directory" && exit 1
	for i in $src_file_list
	do
		case "$i" in 
			*.md ) echo "$i" "is markdown" ; generate_md "$i" ;;
			*) echo "$i" "is NOT markdown";;
		esac
		
	done
}

main "${@}" 
