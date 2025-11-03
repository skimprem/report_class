#!/bin/bash -
#===============================================================================
#
#          FILE: install.sh
#
#         USAGE: ./install.sh
#
#   DESCRIPTION: 
#
#       OPTIONS: ---
#  REQUIREMENTS: ---
#          BUGS: ---
#         NOTES: ---
#        AUTHOR: ROMAN SERMYAGIN (), SERMYAGIN_RA@NSDI.ROSREESTR.RU
#  ORGANIZATION: 
#       CREATED: 16.09.2021 13:25:45
#      REVISION:  ---
#===============================================================================

set -o nounset                                  # Treat unset variables as an error

sudo mkdir -p `kpsewhich --var-value TEXMFLOCAL`/tex/latex/
sudo cp -r geodrep/ `kpsewhich --var-value TEXMFLOCAL`/tex/latex/
sudo texhash
