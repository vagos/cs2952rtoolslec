#!/usr/bin/env bash

target="$1"
bib_pattern="[veryshorttitle:lower]:[auth:lower]:[year]"

usage()
{
  echo "Usage: $0 <FILE.bib>"
  exit 1
}

if [ -z "$target" ]; then
  usage
fi

# Check if target ends in .bib
if [[ "$target" != *.bib ]]; then
  usage
fi

bibtex-tidy "$target"            \
--no-escape                      \
--sort                           \
--sort-fields                    \
--duplicates                     \
--blank-lines                    
# --enclosing-braces=title,journal \
# --modify
# --generate-keys "$bib_pattern"   \
