#!/bin/bash
umask 002

# script to move basta data from the spirit server to epfl
# adapted for moving L1 files in 2026
# H.Corden 08/09/2026


REMOTE='spiritx1'
level='L1'

# Start a multiplexed SSH master connection in the background
#ssh -MNf "$REMOTE"

for site in d17 d47 d85 dmc; do
	for res in 12m5 25m; do

          # Pull file from remote to local
          rsync -rva $REMOTE:/bdd/AWACA/TRANSECT_PROCESSED/${site^^}/BASTA/$level/$res/  /awaca/raid/$site/basta/data/$level/$res/

        done
done

#ssh -O exit $REMOTE

