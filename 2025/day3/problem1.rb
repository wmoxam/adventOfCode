total = 0

$stdin.read.each_line do |bank|
  bank.chomp!

  next if bank.size == 0

  first_digit = bank[0..-2].split(//).sort.last
  idx = bank.index(first_digit)
  last_digit = bank[idx+1..-1].split(//).sort.last

  total += (first_digit + last_digit).to_i
end

puts total
