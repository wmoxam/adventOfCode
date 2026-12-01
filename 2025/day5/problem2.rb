fresh = 0

ranges = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  if line.index(/-/)
    ranges << line.split(/-/).map(&:to_i)
  end
end


ranges.sort! do |a, b|
  a[0] <=> b[0]
end

combined_ranges = []

ci = 0

ranges.each_with_index do |r, i|
  if i == 0
    combined_ranges << r
  end

  if r[0] <= combined_ranges[ci][1]
    combined_ranges[ci][1] = r[1] if r[1] > combined_ranges[ci][1]
  else
    ci += 1
    combined_ranges << r
  end
end

diffs = combined_ranges.map { |r| r[1] - r[0] + 1 }

puts diffs.sum
