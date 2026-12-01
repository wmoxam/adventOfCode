invalids = []

ranges = $stdin.read.chomp.split(/,/)

ranges.each do |range|
  first,last = range.split(/-/).map(&:to_i)

  first.upto(last) do |i|
    s = i.to_s
    next if s.size % 2 == 1

    mid = (s.size / 2) - 1
    a,b = s[0..mid], s[mid+1..-1]

    invalids << i if a == b
  end
end

puts invalids.sum
