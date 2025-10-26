#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"

source "${groot}/common.sh"

# pushd allows duplicates to be added to ${DIRSTACK[@]}
# this stops that ;)

# adds argument to a set, as in the mathematical object.
pdx(){

  # user specified destination
  local dst=$( cannonPath "${1}" )

  # check DIRSTACK array for existing entry
  for i in "${!DIRSTACK[@]}"
  do

    # dentry
    d="${DIRSTACK[${i}]}"

    # if found; ie. entry already in the set;
    if [[ "${d}" == "${dst}" ]]
    then
      # pushd to numbered entry in DIRSTACK
      # and exit
      builtin pushd +${i} 1>/dev/null
      return 0
    fi

  done

  # presume dst is a new entry and pushd with DIRSTACK modification
  builtin pushd "${dst}" 1>/dev/null

  IFS=$' \t\n'
}

function zdd() {

  # use fzf to delete entries in ${DIRSTACK[@]}
  # uses the indices returned by 'dirs -v'
  for i in $(
    dirs -v | \
      fzf --bind "alt-space:toggle-all,alt-a:toggle-all,alt-d:deselect-all,alt-q:abort,alt-s:toggle" \
        --header 'zdd - delete entries' \
        --cycle \
        --smart-case \
        --reverse --tac \
        -m -s -e --tac | \
      cut -d' ' -f 2
  )
  do
    popd +${i} &>/dev/null
  done
}
