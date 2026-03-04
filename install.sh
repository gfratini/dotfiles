#!/bin/bash

flavour=gruvbox
[ "$1" != "" ] && flavour=$1

vars_from_file() {
	local -n map=$1

	while read -r line; do 
		[[ "$line" = "#"* ]] || [[ "$line" = "" ]] && continue
		line=$(sed 's/#.*//' <<< "$line")
		kv=($(tr "=" "\n" <<< "$line"))
		map["${kv[0]}"]="${kv[@]:1}"
	
		[ "$DEBUG" = "1" ] && echo ${kv[0]}=${map[${kv[0]}]}
	done < $2
}

####
## Gather variables
###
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

# only template files
files=$(find config -type f -name "*.tpl")
for tpl_file in $files; do
	dir=$target/$(dirname $tpl_file)
	file=$dir/$(basename $tpl_file .tpl)
	mkdir -p $dir
	sed -e "$sed_program" $tpl_file > $file
done

# copy all other files
files=$(find config -type f -not -name "*.tpl")
for file in $files; do
	dir=$target/$(dirname $file)
	mkdir -p $dir
	cp $file $dir/$(basename $file)
done

# home=$HOME
link_dir=tmp/.config

link_from_to() {
	if [ "$3" = "OVERWRITE" ]; then
		rm -f $2
	fi
	mkdir -p $(dirname $2)
	ln -sf $1 $2
}

cut_prefix() {
	sed "s|^$2||" <<< $1
}

OVERWRITE=p

files=$(find $target -type f)
for file in $files; do
	target_file=$link_dir/$(cut_prefix $file $target/config/)
	if  [ -f $target_file ]; then
		if [ "$OVERWRITE" = "p" ]; then 
			ok=
			while [ "$ok" != y ]; do
				echo -n "file $target_file already exists, overwrite? [y/Y/n/N] uppercase means all: "
				read -n1 OVERWRITE 
				echo
				case $OVERWRITE in
					y | n | Y | N) ok=y ;;
					*)  ok=n
				esac
			done
		fi

		if [ "$OVERWRITE" = n ]; then
			OVERWRITE=p
			echo "$target_file skipped"
		elif [ "$OVERWRITE" = y ]; then
			OVERWRITE=p
			link_from_to $file $target_file OVERWRITE
			echo "$target_file overwritten"
		elif [ "$OVERWRITE" = Y ]; then
			link_from_to $file $target_file OVERWRITE
			echo "$target_file overwritten"
		else
			echo "$target_file already exists, skipping"
		fi
	else 
		link_from_to $file $target_file
		echo "$target_file installed"
	fi
done

