#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"
source "${groot}/mkdir.sh"
source "${groot}/pushd.sh"

# cd-extended function
cannonPath(){

  local retPath=""

  case "${1}" in
    -)    retPath="${OLDPWD}";;
    ~|'') retPath="${HOME}";;
    *)    retPath="${1}";;
  esac
  
  realpath -qms "${retPath}"

}

cdx(){
  # set -x
  local cpath=$( cannonPath "${1}" )
  if [[ -e "${cpath}" || -L "${cpath}" ]]
  then
    if [[ ! -d "${cpath}" ]]
    then
      cpath=$( dirname "${cpath}" )
    fi
  else
    mdx "${cpath}"
  fi
  # set+x
  if [[ $? -eq 0 ]]
  then
    builtin cd "${cpath}"
  fi
}

function zd () {

  # get destination from ${DIRSTACK[@]} via fzf
  local dst="$(
         dirs -v | \
           fzf -q "${1}" \
             --bind 'alt-q:abort,enter,zero:accept-or-print-query' \
             --header 'zd -- switchto' \
             --cycle +m -s -e \
             --reverse | \
           cut -d' ' -f 4-
      )";

  # if user supplies a dst try and cdx into it
  if [[ -n "${dst}" ]]
  then
   cdx "${dst}"
  fi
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
