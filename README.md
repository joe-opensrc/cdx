## cdx -- CD eXtended; cd with some tweaks

A Hideously Functional⁽™⁾ suite of small tweaks to cd, pushd, mkdir\
+ some fzf uix stuff I find useful.

Note the quality isn't really production-ready\
so YMMV; USE-ASIS / NO-WARRANTY, etc... ;D

###  mdx:

    mkdir with a simple user prompt;
    it also enables the '-p' flag

###  pdx:

    pushd without adding duplicates to the DIRSTACK array

###  cdx:

    cd using the above two functions, i.e:
      - optionally mkdir the missing path
      - then pushd into the requested destination (without duplicating DIRSTACK entry).
      - cd into the directory of a file: e.g., cdx /path/to/file -> cdx /path/to 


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

  Many, probably.  Well, we are messing with some\
  venerable old programs in a rather laissez-faire kind of way ;)

  So do watch out for caveats around symlink handling ('cd -L', etc), and special
  variables like '-', etc.
