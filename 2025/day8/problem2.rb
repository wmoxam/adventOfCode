boxes = []

$stdin.each_line do |line|
  line.chomp!

  next if line.size == 0

  x,y,z = line.split(/,/).map(&:to_i)
  boxes << [x,y,z]
end

def distance(a, b)
  Math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2])** 2).abs
end

shortest_pairs = boxes.combination(2).to_a.sort do |a,b|
  distance(a[0], a[1]) <=> distance(b[0], b[1])
end

circuits = []
last_pair = nil
i = 0

# merge circuits with a common element
while last_pair == nil
  pair = shortest_pairs[i]

  i += 1

  to_merge = circuits.select {|c| c.include?(pair[0]) || c.include?(pair[1]) }
  if to_merge.size > 0
    new_circuit = pair
    to_merge.each do |circuit|
      new_circuit += circuit
      circuits = circuits - [circuit]
    end
    circuits << new_circuit.uniq
  else
    circuits << pair
  end

  if circuits.size == 1 && circuits.first.size >= boxes.size
    last_pair = pair
  end
end

puts pair[0][0] * pair[1][0]
