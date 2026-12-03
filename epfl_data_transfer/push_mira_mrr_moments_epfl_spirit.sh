#!/bin/bash
# H.Corden 08/09/2026
# script to push the mrr and mira moments files to spirit
# Pierre T is interested in the MRR moments files
# Nathan G is interested in the MIRA moments files 

umask 002

REMOTE='spiritx1' # the ssh link config is in the .ssh/config file

dt=$(date '+%Y/%m/%d %H:%M:%S');

echo "$dt Pushing moments from ltesrv2 to spirit"

# raid MIRA and MRR
for site in d17 d47 d85 dmc; do
	rsync -rva /awaca/raid/$site/mrr/data/moments/ $REMOTE:/bdd/AWACA/TRANSECT/mrr/$site/moments/
	rsync -rva /awaca/raid/$site/mira/data/moments/ $REMOTE:/bdd/AWACA/TRANSECT/mira/$site/moments/	
done
