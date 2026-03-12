#!/bin/bash

print_help() {
	cat <<EOF
usage: gen.sh [flavour] [options]...

arguments:
	flavour
		the flavour to apply, list available under flavours/
		default is gruvbox

options:
	--install | -i
		install the configuration to \$HOME/.config
		(run gen.sh --install --help or see ./scripts/install.sh for more details)


	--force | -f
		use together with --install, overwrite the configuration
		in case folder exists and is not empty, if unset will be prompted

	--clean
		use together with --install, cleanly install the configuration
		WARINING! this will delete everything in the install path! backup important files!
		
	--help
		print this help
EOF
}

POS_ARGS=()

INSTALL=n
INSTALL_FLAGS=

while [ $# -gt 0 ]; do 
	case $1 in 
		-i|--install)
			INSTALL=y
			[ "$2" = "--help" ] && ./scripts/install.sh --help && exit
			shift
			;;

		--clean)
			INSTALL_FLAGS+=" --clean"
			shift
			;;

		-f|--force)
			INSTALL_FLAGS+=" --force"
			shift
			;;

		--help)
			print_help
			exit
			;;

		-*)
			echo unknown option "'$1'"
			exit 1
			;;

		*)
			POS_ARGS+=("$1")
			shift
			;;
	esac
done

set -- "${POS_ARGS[@]}"


flavour=gruvbox
[ "$1" != "" ] && flavour="$1"

if [ ! -d ./flavours/$flavour ]; then
	echo "flavour '$flavour' not found"
	exit
fi

vars_from_file() {
	local -n map=$1

	while read -r line; do 
		([[ "$line" = "#"* ]] || [[ "$line" = "" ]]) && continue
		line=$(sed 's/#.*//' <<< "$line")
		kv=($(tr "=" "\n" <<< "$line"))
		map["${kv[0]}"]="${kv[@]:1}"
	
		[ "$DEBUG" = "1" ] && echo ${kv[0]}=${map[${kv[0]}]}
	done < $2
}


####
## Gather variables
###
echo "Using $flavour flavour"
declare -A vars
vars_from_file vars ./flavours/$flavour/vars

if [ "$DEBUG" = "1" ];then
	for k in ${!vars[@]}; do
		echo found var $k = ${vars[$k]}
	done
fi


sed_program=

for k in ${!vars[@]}; do
	sed_program+='s/{{ '$k' }}/'${vars[$k]}'/g; '
done

# rendering target, not the final place
target=$(dirname $(realpath $0))/rendered

echo "Rendering templates..."
files=$(find config -type f)
for tpl_file in $files; do
	dir=$target/$(dirname $tpl_file)
	file=$dir/$(basename $tpl_file .tpl)
	mkdir -p $dir
	sed -e "$sed_program" $tpl_file > $file
done

if [ "$INSTALL" = "y" ]; then
	bash ./scripts/install.sh $INSTALL_FLAGS
fi
