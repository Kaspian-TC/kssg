#!/bin/sh 
errMsg() {
	echo 2>&1 "[ERROR]" $@
}

# Whatever markdown to html converter you like, as long as it is of the form:
# `md_to_html filename.md` and produces pipeable text. Only the html body 
# and not the whole html file should be generated
md_to_html() {
	lowdown
}

makeBefore(){
	echo "<html>\n"\
	"<head></head>\n"\
	"<body>\n"
}

# creates the html files in the right location
generateMd() {
	local filepath="$1"
	local html_body=$(md_to_html < "$SRC/$filepath" | cat) 
	# 
	#echo $html_body
	# add before and after

	local before_html=$(makeBefore)
	local after_html="</body>\n</html>"

	echo "$before_html" "$html_body" "$after_html" > "$DST/${filepath%.md}.html" 
}

copyOver() {
	local filepath=$1
}
main() {
	# check args == 2
	test "$#" -ne 2 && errMsg "Needs 2 args!" && exit 1
	# get source and destination (only global vars)
	SRC=$1
	DST=$2
	# check if source exists
	test ! -d "$SRC" && errMsg "Source directory doesn't exist" && exit 1
	# create destination if it doesn't exist
	mkdir -p "$DST" 
	local src_file_list=$(ls "$SRC")
	# check file list isn't empty
	test -z "$src_file_list" && errMsg "No files in source directory" && exit 1
	# filepath can also be a directory
	for filepath in $src_file_list
	do
		case "$filepath" in 
			*.md ) generateMd "$filepath" ;;
			* ) copyOver "$filepath";;
		esac
		
	done
}

main "${@}" 
