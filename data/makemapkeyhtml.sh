sh sortmapkey.sh
awk -f mapkeytable.awk -v cols=3 mapkeysorted.tsv >mapkey.html
awk -f mapkeytable.awk -v cols=4 mapkeysorted.tsv >mapkey4.html

