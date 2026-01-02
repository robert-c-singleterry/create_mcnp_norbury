#!/bin/csh
#
echo
echo "********************  Executing the neutron_1 test  *******************"
echo
fpm run -- 'neutron' Data/neutron_1.csv Data/neutron_1.meta >& neutron_1.log
foreach file ( `ls -1 Out/5_10_20_30_40_60_80` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/5_10_20_30_40_60_80/$file
    echo "End Differences"
    rm $file
    echo
end
#
echo
echo "********************  Executing the neutron_2 test  *******************"
echo
fpm run -- 'neutron' Data/neutron_2.csv Data/neutron_2.meta >& neutron_2.log
foreach file ( `ls -1 Out/15_30_45_60_75_90` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/15_30_45_60_75_90/$file
    echo "End Differences"
    rm $file
    echo
end
#
