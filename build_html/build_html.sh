#!/bin/bash

# Build the wang2200.org website via the Template Toolkit templating system.

echo "-------- creating pc help files --------"

ttree --binmode=1 --eval_perl --define os=pc  --dest=../html     --file=./ttree_html.cfg
echo "Copying image files"
mkdir -p ../html/img
rsync -a img-pc/ ../html/img/

echo "-------- creating os x help files --------"

ttree --binmode=1 --eval_perl --define os=mac --dest=../html_osx --file=./ttree_html.cfg
echo "Copying image files"
mkdir -p ../html_osx/img
rsync -a img-mac/ ../html_osx/img/

