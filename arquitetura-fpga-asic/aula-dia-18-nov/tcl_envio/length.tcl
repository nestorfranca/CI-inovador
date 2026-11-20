proc length {list_l} {
    set cont 0

    foreach elemento $list_l {
        set cont [expr $cont + 1]
    }

    return $cont
}

set list_l {5 8 19 20 00 14 2 5 7 3 6 9}

puts [length $list_l]
