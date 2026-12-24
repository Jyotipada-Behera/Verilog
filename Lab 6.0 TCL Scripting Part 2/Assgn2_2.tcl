set fh [open rtl.txt r+]
set data [read $fh]

set designs ""

regsub -all "\n" $data " " designs

puts "$designs"