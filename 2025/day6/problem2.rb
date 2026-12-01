inputs = []

$stdin.read.each_line do |line|
  line.chomp

  next if line.size == 0

  inputs << line.split(//).reverse
end

num = inputs.map(&:size).sort.last

# adjust due to my editor killing EOL white space
inputs.each do |input|
  input.insert(0, " ") if input.size < num
end

total = 0

calculation = []
op = nil

0.upto(num - 1) do |x|
  number_pieces = inputs.map do |line|
    line[x]
  end

  last = number_pieces.pop
  op = last if last == '+' || last == '*'

  number = number_pieces.join("")

  if number.match(/\d/) == nil || x == num - 1

    if x == num - 1
      calculation << number.to_i
    end

    puts calculation.join(" #{op} ")

    case op
    when '*'
      total += calculation.map(&:to_i).inject(1) {|r, v| r * v}
    when '+'
      total += calculation.map(&:to_i).sum
    else
      puts "Invalid op '#{op}'"
    end

    calculation = []
    op = nil
  else
    calculation << number.to_i
  end
end

puts total
