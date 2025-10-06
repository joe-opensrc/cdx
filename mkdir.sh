#!/bin/bash

# mdx: prompt the user for a path, then create it with 'mkdir -p' 
mdx(){

  IFS=$'\n'
  
  # user specified destination
  local dst="${1}"
  local akey=$'\n'  

  # if dst is specified + doesn't exist
  if [[ -n "${dst}" ]]
  then
    # local dreal="$( realpath ${dst} 2>/dev/null )"
    local dreal="${dst/#~/${HOME}}"
    if [[ ! -e "${dreal}" ]]
    then
      # prompt user to continue
      echo -ne "mkdir?: \"${dst}\"  \n(<enter> to accept; <any> to abort)\n" >&2
      read -s -N1 ans 

      # if user hits defined "accept" key
      # defaults to <Enter>
      if [[ "$ans" != "${akey}" ]]
      then
        echo 'mdx: aborted!' >&2
        return 9
      fi

      # create the path
      mkdir -p "${dreal}"
    fi
  fi

  IFS=$' \t\n'

}
