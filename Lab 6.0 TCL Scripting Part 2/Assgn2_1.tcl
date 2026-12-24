puts "****Writing Verilog Block Interface****"

set modname "Up_Dn_Counter"

set in_ports [list IN Load Up Down CLK]
set in_ports_width [list 4 1 1 1 1]
set out_ports [list High Counter Low]
set out_ports_width [list 1 4 1]

puts "module $modname ("

foreach port $in_ports width $in_ports_width {
    if {$width == 1} {
        puts "    input        $port,"
    } else {
        set msb [expr {$width - 1}]
        puts "    input  \[$msb:0\] $port,"
    }
}

set last_idx [expr {[llength $out_ports] - 1}]
set idx 0

foreach port $out_ports width $out_ports_width {
    set comma [expr {$idx == $last_idx ? "" : ","}]
    
    if {$width == 1} {
        puts "    output       $port$comma"
    } else {
        set msb [expr {$width - 1}]
        puts "    output \[$msb:0\] $port$comma"
    }
    incr idx
}

puts ");"
