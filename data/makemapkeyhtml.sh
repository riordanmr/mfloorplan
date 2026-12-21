sh sortmapkey.sh
awk -f mapkeytable.awk -v cols=3 mapkeysorted.tsv >mapkeytable3.html
awk -f mapkeytable.awk -v cols=4 mapkeysorted.tsv >mapkeytable4.html

