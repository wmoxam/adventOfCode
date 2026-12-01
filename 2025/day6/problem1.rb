inputs = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  inputs << line.strip.split(/\s+/)
end

total = 0

num = inputs.first.size

0.upto(num - 1) do |x|
  calculation = inputs.map do |line|
    line[x]
  end

  op = calculation.pop

  case op
  when '*'
    total += calculation.map(&:to_i).inject(1) {|r, v| r * v}
  when '+'
    total += calculation.map(&:to_i).sum
  else
    puts "Invalid op '#{op}'"
  end
end

puts total
