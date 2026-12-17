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


# creates the html files in the right location
generateMd() {
	local filepath="$1"
	makeBefore(){
		local title=$1
		echo "<!DOCTYPE html>\n"\
		"<html>\n"\
		"<head>"\
		"	<title>"$title"</title>"\
		"</head>\n"\
		"<body>\n"
	}
	makeAfter(){
		echo "</body>\n</html>"
	}

	local html_body=$(md_to_html < "$SRC/$filepath" | cat) 
	local basefilename=$(basename $filepath .md)
	local before_html=$(makeBefore $basefilename)
	local after_html=$(makeAfter)

	echo "$before_html" "$html_body" "$after_html" > "$DST/${filepath%.md}.html" 
}

copyOver() {
	local filepath=$1
	echo "copying over" $filepath
	cp -r "$SRC"/$filepath "$DST"/$filepath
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
	# check file list isn't empty
	test -z "$src_file_list" && errMsg "No files in source directory" && exit 1
	# filepath can also be a directory
	for filepath in $src_file_list
	do
		case "$filepath" in 
			*.md ) generateMd "$filepath" ;;
			* ) copyOver "$filepath";; # nested markdown isn't important
		esac
		
	done
}

main "${@}" 
