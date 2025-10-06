#!/bin/bash

groot="$( dirname $( realpath ${BASH_SOURCE[0]} ) )"
source "${groot}/mkdir.sh"
source "${groot}/pushd.sh"

# if you feel brave ;)
# uncomment this:
# alias cd="cdx"

# cd-extended function
cdx () {

  # user specified destination
  local dst="${1:-${HOME}}"
  # handle '~/path'
  local dreal="${dst/~/${HOME}}"
  [[ "${dst}" == "-" ]] && dst="${OLDPWD}";
  # if dst doesn't exist and isn't the special variable '-'
  if [[ ! -e "${dreal}" ]]
  then

    # ask user if they wish to create it first
    mdx "${dst}"

    # abort if user aborted ;)
    if [[ ${?} -eq 9 ]]
    then
      echo "cd: aborted!" >&2
      return 9
    fi
  # otherwise if the dst is /not/ a dir
  elif [[ ! -d "${dreal}" ]]
  then

    # get the dirname of this "non-dir" object
    dst="$( dirname ${dreal} )"

  fi

  # pushd into the dst;
  pdx "${dst}"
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
