#!/bin/sh 
err_msg() {
	echo 2>&1 "[ERROR]" $@
}

# Whatever markdown to html converter you like, as long as it is of the form:
# `md_to_html filename.md` and produces pipeable text. Only the html body 
# and not the whole html file should be generated
md_to_html() {
	lowdown
}
# creates the html files in the right location
generate_md() {
	local filename=$1
	echo "filename" "$1"
	md_to_html < "$SRC/$filename" | cat > "$DST/${filename%.md}.html"
}

copy_over() {
	echo "$1" "isn't makrdown?!?!?"
}
main() {
	# check args == 2
	test "$#" -ne 2 && err_msg "Needs 2 args!" && exit 1
	# get source and destination (only global vars)
	SRC=$1
	DST=$2
	# check if source exists
	test ! -d "$SRC" && err_msg "Source directory doesn't exist" && exit 1
	# create destination if it doesn't exist
	mkdir -p "$DST" 
	local src_file_list=$(ls "$SRC")
	# check file list isn't empty
	test -z "$src_file_list" && err_msg "No files in source directory" && exit 1
	# filepath can also be a directory
	for filepath in $src_file_list
	do
		case "$filepath" in 
			*.md ) generate_md "$filepath" ;;
			* ) copy_over "$filepath";;
		esac
		
	done
}

main "${@}" 
