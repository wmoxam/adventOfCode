fresh = 0

ranges = []
ingredients = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  if line.index(/-/)
    ranges << line.split(/-/).map(&:to_i)
  else
    ingredients << line.to_i
  end
end

ingredients.each do |i|
  fresh += 1 if ranges.any? {|r| i >= r[0] && i <= r[1]}
end

puts fresh
