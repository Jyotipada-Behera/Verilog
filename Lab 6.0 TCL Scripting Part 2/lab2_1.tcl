puts "**** Arrays & Procedures ****"

proc average {person} {
    upvar $person arr
    set size [array size arr]
    set keys [array names arr]
    set sum 0
    foreach key $keys {
        set sum [expr $sum + $arr($key)]
    }
    return [expr $sum / $size]
}

array set person {
    waves 70
    electronics 85 
    control 70
    comm 88
    }
array set person2 {
    waves 66
    electronics 80
    control 88
    comm 69
    }
array set person3 {
    waves 72
    electronics 77
    control 70
    comm 88
    }

set person1_GPA [average person]
set person2_GPA [average person2]
set person3_GPA [average person3]

puts "Person 1 GPA: $person1_GPA"
puts "Person 2 GPA: $person2_GPA"
puts "Person 3 GPA: $person3_GPA"