$diagram = []

$stdin.read.each_line do |line|
  line.chomp!

  next if line.size == 0

  $diagram << line.strip
end

class Node
  attr_accessor :left
  attr_accessor :right
end

beam_positions = {}

root = Node.new
beam_positions[$diagram.shift.index('S')] = root

size = 0

$diagram.each do |map|
  new_positons = {}

  next if map.match(/^\.+$/)

  beam_positions.each_pair do |p, node|
    if map[p] == '^'
      node.left = Node.new
      node.right = Node.new

      new_positons[p - 1] = node.left
      new_positons[p + 1] = node.right
    else
      new_positons[p] = node
    end
  end

  size += (beam_positions.keys - new_positons.keys).size

  beam_positions = new_positons
end

def count_paths_to_leaves(node)
  return 0 if node.nil?

  count_paths_to_leaves(node.left) + count_paths_to_leaves(node.right) + 1
end

puts count_paths_to_leaves(root)
