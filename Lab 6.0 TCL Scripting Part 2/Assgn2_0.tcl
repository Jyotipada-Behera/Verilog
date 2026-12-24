puts "****Assignment 2.0****"

set cities [list cairo alexandria damietta dakahlia faiyum sohag aswan]
set Cities_New []

foreach city $cities {
    set first_letter [string toupper [string index $city 0]]
    set rest_of_city [string range $city 1 end]
    set new_city [string cat $first_letter $rest_of_city]
    lappend Cities_New $new_city
}

puts "Cities in Uppercase: $Cities_New"