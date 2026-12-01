class Node
  attr_accessor :label
  attr_accessor :output_labels

  def initialize(label, output_labels)
    @label = label
    @output_labels = output_labels
  end

  def outputs
    output_labels.map do |l|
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

def traverse(node)
  return 1 if node.label == 'out'

  node.outputs.map {|n| traverse(n) }.sum
end

puts traverse($nodes['you'])
