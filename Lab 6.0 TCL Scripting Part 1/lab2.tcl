puts "**** String Manipulation Lab ****"
set str1 {ram@gmail.com}
set str2 {hari@gmail.com}

puts "The length of str1 is [string length $str1]"
puts "str1 email name is [string toupper [string range $str1 0 [string last @ $str1]-1]]"
puts "Domain name of str2 is [string range $str2 [string last @ $str2]+1 [string last . $str2]-1]"

set str1 "[string range $str1 0 [string last @ $str1]-1]@hotmail.com"
puts $str1

if {[string match *gmail* $str1]} {
    puts "gmail account"
} else {
    puts "not a gmail account"
}
