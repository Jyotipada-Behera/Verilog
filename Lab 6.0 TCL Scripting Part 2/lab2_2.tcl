puts "**** File I/O & Regsub Lab****"

set fh [open "interface.txt" r+]
set data [read $fh]

set fh2 [open "interface_tb.txt" w+]

regsub -all input $data reg data
regsub -all output $data wire data

set in_ports [list IN Load Up Down CLK]
set out_ports [list High Counter Low]

foreach port $in_ports {
    regsub $port $data "i_$port;" data
}

foreach port $out_ports {
    regsub $port $data "o_$port;" data
}

puts $fh2 $data

close $fh
close $fh2