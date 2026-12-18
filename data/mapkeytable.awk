BEGIN {
    FS = "\t"
}

function html(text, escaped) {
    escaped = text
    gsub(/&/, "\\&amp;", escaped)
    gsub(/</, "\\&lt;", escaped)
    gsub(/>/, "\\&gt;", escaped)
    return escaped
}

NF >= 2 {
    sub(/\r$/, "", $2)

    if (count == 0 || $2 != item[count]) {
        item[++count] = $2
        locations[count] = $1
        last_location = $1
    } else if ($1 != last_location) {
        locations[count] = locations[count] ", " $1
        last_location = $1
    }
}

END {
    if (cols < 1)
        cols = 1

    rows = int((count + cols - 1) / cols)

    print "<style>"
    print "  .mapkey { border-collapse: collapse; table-layout: fixed; width: 100%; }"
    print "  .mapkey td { min-width: 0; overflow: hidden; padding: .2em .8em; vertical-align: top; }"
    print "  .mapkey .entry { align-items: baseline; display: flex; min-width: 0; }"
    print "  .mapkey .name { min-width: 0; order: 1; overflow-wrap: anywhere; }"
    print "  .mapkey .entry::after {"
    print "    border-bottom: 1px dotted currentColor;"
    print "    content: \"\";"
    print "    flex: 1 1 auto;"
    print "    margin: 0 .35em;"
    print "    min-width: .75em;"
    print "    order: 2;"
    print "  }"
    print "  .mapkey .locations { flex: 0 0 auto; order: 3; white-space: nowrap; }"
    print "</style>"
    print "<table class=\"mapkey\">"
    print "  <tbody>"

    for (row = 1; row <= rows; row++) {
        print "    <tr>"
        for (column = 0; column < cols; column++) {
            entry_index = column * rows + row
            if (entry_index <= count) {
                printf "      <td><span class=\"entry\"><span class=\"name\">%s</span><span class=\"locations\">%s</span></span></td>\n", \
                    html(item[entry_index]), html(locations[entry_index])
            } else {
                print "      <td></td>"
            }
        }
        print "    </tr>"
    }

    print "  </tbody>"
    print "</table>"
}
