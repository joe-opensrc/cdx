#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"

source "${groot}/common.sh"

mdx(){

  local cpath=$( cannonPath "${1}" )
  local ans=""

  if [[ ! -d "${cpath}" ]]
  then
    echo -ne "mkdir?: \"${cpath}\" \n" >&2

    read -s -N1 ans
    if [[ "${ans}" == $'\n' ]]
    then
      mkdir -vp "${cpath}" 
    else
      echo -n "cancelled." >&2
      return 1 
    fi
  else
    echo "dir already exists: '${cpath}'" >&2
  fi

  return 0
}
