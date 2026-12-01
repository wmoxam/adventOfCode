invalids = []

ranges = $stdin.read.chomp.split(/,/)

def divisors_of(num)
  (1..num).select { |n| num % n == 0 }
end

ranges.each do |range|
  first,last = range.split(/-/).map(&:to_i)

  first.upto(last) do |i|
    s = i.to_s
    size = s.size

    divisors_of(size).each do |sub_size|
      next if sub_size == size

      a = s[0..(sub_size - 1)]
      if (a * (size / sub_size)) == s
        invalids << i
        break
      end
    end
  end
end

puts invalids.sum
