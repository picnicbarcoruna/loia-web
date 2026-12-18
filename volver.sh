#!/bin/bash
# Vuelve a la web antigua
set -e
cd ~/source
[ -d public-antigua ] && rm -rf public-fallida && mv public public-fallida && mv public-antigua public && echo VUELTA-OK
