## cdx -- CD eXtended; cd with some tweaks

A Hideously Functional⁽™⁾ suite of small tweaks to\
cd, pushd, mkdir and some fzf uix stuff I find useful.

Comes AS-IS, eg. with no warranty, etc... ;D

### Install

```bash
  cd /some/path
  git clone https://github.com/joe-opensrc/cdx
  source /some/path/to/cdx/cdx.sh
```

###  mdx:

    - mkdir with a simple user prompt;
    - it also enables the '-p' flag

###  pdx:

    - pushd without adding duplicates to the DIRSTACK array

###  cdx:

    - uses the above two functions, e.g.:
        
        - mkdir the missing path ( if required )
        - pushd into path ( without duplicating DIRSTACK entry )
        
    - also cds into the directory of a file: e.g., cdx /path/to/file -> cdx /path/to 


## RAISON D'ETRE:
  Basically the main reason is to reduce this:
  
```bash
  > cd path/to/nope
  bash: cd: path/to/nope: No such file or directory
  > mkdir -p path/to/nope
  > cd path/to/nope
```
  to this:
  
```bash
  > cdx path/to/nope
  mkdir?: "path/to/nope"
  (enter to accept; any to abort)
```

## LIMITATIONS:

  Many, probably. :D
  
  Well, we are messing with some venerable old programs\
  in a rather laissez-faire kind of way ;)

  So do watch out for caveats around symlink\
  handling ('cd -L', etc), and special variables like '-', etc.
