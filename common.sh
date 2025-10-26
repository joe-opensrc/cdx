#!/bin/bash

# cd related path cannonicalization
# because quoted paths aren't subject to tilde or dash expansion
cannonPath(){

  local retPath=""
  case "${1}" in
    ~*) retPath="${1/#~/${HOME}}";;
     ~) retPath="${HOME}";;
     -) retPath="${OLDPWD}";;
    '') echo 'error: you must supply a path!' >&2; return 1;;
     *) retPath="${1}";;
  esac
  
  realpath -qms "${retPath}"

}
