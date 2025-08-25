#!/bin/bash
curl -s https://www.amfiindia.com/spages/NAVAll.txt -o NAVAll.txt
awk -F"|" 'NR==1{print "SchemeName\tAssetValue"} NR>1{print $4 "\t" $5}' NAVAll.txt > nav_data.tsv
echo "Data saved in nav_data.tsv"
