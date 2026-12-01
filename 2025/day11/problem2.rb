class Node
  attr_accessor :label
  attr_accessor :output_labels

  def initialize(label, output_labels)
    @label = label
    @output_labels = output_labels
  end

  def outputs
    @outputs ||= output_labels.map do |l|
      $nodes[l]
    end
  end
end

$nodes = {}

$stdin.each_line do |line|
  line.chomp!

  next if line.size == 0

  label,outputs = line.split(/:/)
  output_labels = outputs.strip.split(/\s+/)

  $nodes[label] = Node.new(label, output_labels)
end

$nodes['out'] = Node.new('out', [])

def traverse(node, seen)
  if node.label == 'out'
    return 1 if seen.select {|s| %w(fft dac).include?(s) }.size == 2
    return 0
  end

  seen << node.label

  puts seen.join(",")

  node.outputs.map do |n|
   if seen.include?(n.label)
    puts "Seen #{n.label}, skipping ..."
     next
   end
    traverse(n, seen.dup)
  end.compact.sum
end

puts traverse($nodes['svr'], [])
