position = 50
count = 0

$stdin.read.each_line do |line|
  dir = line[0]
  distance = line [1..-1].to_i

  position =  if dir == 'L'
    (position - distance) % 100
  else
    (position + distance) % 100
  end

  count += 1 if position == 0
end

puts count
