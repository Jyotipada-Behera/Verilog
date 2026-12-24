puts "**** List Operations Lab****"

set lst0 [list Jan Mar April May]
set lst1 {June July August}

puts $lst0
puts $lst1

puts "Length of lst0: [llength $lst0]"
puts "Third item of lst1: [lindex $lst1 2]"

if {[lsearch $lst1 Oct] != -1} {
    puts "Oct exists in the list"
} else {
    puts "Oct is not in the list"
}

set lst0 [linsert $lst0 1 Feb]
puts $lst0
lappend lst1 Sep Oct Nov Dec
puts $lst1

set list2 [concat $lst0 $lst1]
puts [lrange $list2 0 end]
puts [join $list2 ", "]

for {set i 0} {$i < [llength $lst0]} {incr i} {
    set x [lindex $lst0 $i]
    puts [string toupper $x]
}

foreach x $lst1 {
    puts [string tolower $x]
}
