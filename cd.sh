#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"

source "${groot}/common.sh"
source "${groot}/mkdir.sh"
source "${groot}/pushd.sh"

# cd-extended function
cdx(){
  # set -x
  local cpath=$( cannonPath "${1:-${HOME}}" )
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
    pdx "${cpath}"
  fi
}

function zd () {

  # get destination from ${DIRSTACK[@]} via fzf
  # local dst=$( cannonPath "${1}" )
  local dst="$(
         dirs -v | \
           fzf -q "${1}" \
             --bind 'alt-q:abort,enter,zero:accept-or-print-query' \
             --header 'zd -- switchto' \
             --cycle +m -s -e \
             --reverse | \
           sed -e 's/^\s\+[0-9]\+\s\+//'
       )";

  # if user supplies a dst try and cdx into it
  if [[ -n "${dst}" ]]
  then
   cdx "${dst}"
  fi
}
