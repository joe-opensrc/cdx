#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"

source "${groot}/common.sh"

# pushd allows duplicates to be added to ${DIRSTACK[@]}
# this stops that ;)

# adds argument to a set, as in the mathematical object.
pdx(){

  # user specified destination
  local dst="${1}"
  dst="${dst/~/${HOME}}"

  IFS=$'\n'

  # reqd cos: weird shell quote issue?
  # if no dst specified; set '~' with current dir as fallback
  [[ -z "${dst}" ]] && dst="${HOME:-.}"
  # don't try and "realpath" special variable '-"
  if [[ "${dst}" == "-" ]]
  then
    # todo: find a better way to handle these quoting issues
    dst="${dst/-/$OLDPWD}"
  else
    # fullpath; keep it real ;)
    dreal="$( realpath ${dst} 2>/dev/null )"
  fi

  # check DIRSTACK array for existing entry
  for i in "${!DIRSTACK[@]}"
  do

    # dentry
    d="${DIRSTACK[${i}]}"

    # if found; ie. entry already in the set;
    if [[ "${d}" == "${dreal}" ]]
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

