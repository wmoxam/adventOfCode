map = []
map2 = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  map << line.split(//)
  map2 << line.split(//)
end

total = 0

height = map.size - 1
width = map.first.size - 1

old_total = 0

while true do
  0.upto(height).each do |y|
    0.upto(width).each do |x|
      next if map[y][x] != '@'

      adjacent = 0
      if y > 0
        if x > 0
          adjacent += 1 if map[y - 1][x - 1] == '@'
        end
        adjacent += 1 if map[y - 1][x] == '@'
        if x < width
          adjacent += 1 if map[y - 1][x + 1] == '@'
        end
      end

      if x > 0
        adjacent += 1 if map[y][x - 1] == '@'
      end

      if x < width
        adjacent += 1 if map[y][x + 1] == '@'
      end

      if y < height
        if x > 0
          adjacent += 1 if map[y + 1][x - 1] == '@'
        end
       adjacent += 1 if map[y + 1][x] == '@'
        if x < width
          adjacent += 1 if map[y + 1][x + 1] == '@'
        end
      end

      if adjacent < 4
        total += 1
        map2[y][x] = 'x'
      end
    end
  end

  break if total == old_total

  old_total = total
  map = map2
end

puts total
