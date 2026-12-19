puts "**** Arithmetic Operations on Integer Operands****"
set A 35
set B 80
set var00 [expr $A + $B]
set var01 [expr $A - $B]
set var02 [expr $A * $B]
set var03 [expr $A / $B]
set var04 [expr $A % $B]

puts "A+B = $var00\nA-B = $var01\nA*B = $var02\nA/B = $var03\nA%B = $var04"

puts "**** Arithmetic Operations on Floating Operands****"
set C 35.0
set D 80
set var05 [expr $C + $D]
set var06 [expr $C - $D]
set var07 [expr $C * $D]
set var08 [expr $C / $D]
#set var09 [expr $C % $D]

puts "C+D = $var05\nC-D = $var06\nC*D = $var07\nC/D = $var08"



