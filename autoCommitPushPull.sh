#!/bin/sh -e

cd ${0%/*} || exit 1

if ! git diff --quiet --exit-code; then
  
  git commit -am "Automatic detection of changes made and commited." && \
  git pull && \
  git push
  
fi
