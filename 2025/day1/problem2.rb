position = 50
count = 0

puts "start: #{position}"

$stdin.read.each_line do |line|
  dir = line[0]
  distance = line [1..-1].to_i

  prev_count = count

  position =  if dir == 'L'
    result = position - distance
    count += (result / 100).abs
    count -= 1 if position == 0
    count += 1 if result % 100 == 0
    result % 100
  else
    result = position + distance
    count += result / 100
    result % 100
  end

  puts "#{line.chomp} -> #{position} :: #{count - prev_count}"
end

puts count

# 6913 - too high
