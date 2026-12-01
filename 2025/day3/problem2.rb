total = 0

$stdin.read.each_line do |bank|
  bank.chomp!

  next if bank.size == 0

  remaining = 12
  digits = []
  idx = 0

  while digits.size < 12
    digit = bank[idx..-remaining].split(//).sort.last

    idx = bank[idx..-remaining].index(digit) + 1 + idx
    remaining -= 1

    digits << digit
  end

  total += (digits.join).to_i
end

puts total
