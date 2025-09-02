#!/bin/bash

## Running with Docker
# execute build only if -b arg is provided
if [ "$1" = "-b" ]; then
    #Build:
    docker build -t sa .
fi
# Run:
docker run -it sa
