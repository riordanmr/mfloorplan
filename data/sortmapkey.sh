tail -n +2 "Bike shop map key - mapkey.tsv" | sort -t $'\t' -k2,2 -k1,1  >mapkeysorted.tsv
