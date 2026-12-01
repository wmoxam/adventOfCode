diagram = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  diagram << line.strip
end

total_splits = 0

num = diagram.first.size

beam_positions = []

beam_positions << diagram.first.index('S')

splits = 0

diagram.each do |map|
  new_positons = []
  beam_positions.each do |p|
    if map[p] == '^'
      splits += 1
      new_positons << p - 1
      new_positons << p + 1
    else
      new_positons << p
    end
  end

  beam_positions = new_positons.uniq
end

puts splits
