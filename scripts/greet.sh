#!/usr/bin/env bash

NAME="${1:-Guest}"

if [ -z "$1" ]; then
   echo "Hello, $NAME!"
else
   echo "Hello, $1!"
fi
