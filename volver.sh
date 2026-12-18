#!/bin/bash
# Vuelve a la web antigua
ln -sfn "$(cat ~/copias/www-enlace-antes.txt)" ~/www && ls -la ~/www && echo VUELTA-OK
