#!/usr/bin/ruby

map = {}

STDIN.each_line do |l|
  l = l.chomp.to_i
  map[l] ||= 0
  map[l] += 1
end

value = 1

puts  map.values.sort.reverse.inspect

map.values.sort.reverse[0..2].uniq.each do |v|
  map.select {|k,v2| v2 == v }.each do |k, _v|
    value *= k
  end
end

puts value
