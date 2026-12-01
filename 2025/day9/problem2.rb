coords = []

max_x = 0
max_y = 0

$stdin.each_line do |line|
  line.chomp!

  next if line.size == 0

  x,y = line.split(/,/).map(&:to_i)

  max_x = x unless x < max_x
  max_y = y unless y < max_y

  coords << [y,x]
end

max_x += 1
max_y += 1

map = []
0.upto(max_y) do
  map << ['.'] * (max_x + 2)
end

# list of line segments of edges
bounds_segments = []
coords.each do |coord|
  map[coord[0]][coord[1]] = 'X'

  y_matches = coords.select {|c| c[0] == coord[0] && c[1] != coord[1]}
  x_matches = coords.select {|c| c[1] == coord[1] && c[0] != coord[0]}

  x_matches.each { |c| bounds_segments << [coord, c]}
  y_matches.each { |c| bounds_segments << [coord, c]}
end

bounds_segments = bounds_segments.map(&:sort).uniq

puts map.map {|m| m.join("")}.join("\n")


bounds_segments.each do |seg|
  seg[0][0].upto(seg[1][0]) do |y|
    map[y][seg[0][1]] = 'O' unless map[y][seg[0][1]] == 'X'
  end

  seg[0][1].upto(seg[1][1]) do |x|
    map[seg[0][0]][x] = 'O' unless map[seg[0][0]][x] == 'X'
  end
end

puts map.map {|m| m.join("")}.join("\n")

# def fetch_segments(a, b)
#   [
#     [a, [a[0], b[1]]],
#     [a, [b[0], a[1]]],
#     [b, [b[0], a[1]]],
#     [b, [a[0], b[1]]]
#   ].map(&:sort).uniq.reject {|c| c[0] == c[1]}
# end

# def intersects?(bound, segment)
#   if vertical?
#   return true
#   false
# end

# def inside_bounds?(a, b)
#   segments = fetch_segments(a,b)

#   $bounds_segments.each do |bound|
#     segments.each do |segment|
#       return false if intersects?(bound, segment)
#     end
#   end

#   true
# end

# areas = coords.combination(2).to_a.map do |a,b|
#   if inside_bounds?(a,b)
#     ((a[0] - b[0]).abs + 1) * ((a[1] - b[1]).abs + 1)
#   else
#     0
#   end
# end.sort

# puts areas.last
