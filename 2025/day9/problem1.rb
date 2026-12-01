coords = []

$stdin.each_line do |line|
  line.chomp!

  next if line.size == 0

  x,y = line.split(/,/).map(&:to_i)
  coords << [x,y]
end

areas = coords.combination(2).to_a.map do |a,b|
  ((a[0] - b[0]).abs + 1) * ((a[1] - b[1]).abs + 1)
end.sort

puts areas.last
