# frozen_string_literal: true

require_relative 'binary_search_trees'

# Driver script for The Odin Project — Binary Search Trees assignment.

print_balanced = lambda do |label, tree|
  puts "=== #{label} ==="
  puts "Balanced? #{tree.balanced?}"
end

print_traversals = lambda do |label, tree|
  puts "--- #{label} ---"
  print 'Level order: '
  tree.level_order { |v| print "#{v} " }
  puts
  print 'Preorder:    '
  tree.preorder { |v| print "#{v} " }
  puts
  print 'Inorder:     '
  tree.inorder { |v| print "#{v} " }
  puts
  print 'Postorder:   '
  tree.postorder { |v| print "#{v} " }
  puts
  puts
end

# 1. Create a BST from random numbers
random_array = Array.new(15) { rand(1..100) }
puts "Random array: #{random_array.inspect}"
puts
tree = BinarySearchTrees::Tree.new(random_array)

# 2. Confirm balanced
print_balanced.call('After initial build', tree)

# 3. Print traversals
print_traversals.call('Initial tree', tree)

# 4. Unbalance by inserting values > 100
[101, 250, 333, 412, 567].each { |v| tree.insert(v) }
puts "Inserted: 101, 250, 333, 412, 567"
puts

# 5. Confirm unbalanced
print_balanced.call('After unbalancing inserts', tree)

# 6. Rebalance
tree.rebalance

# 7. Confirm balanced again
print_balanced.call('After rebalance', tree)

# 8. Print traversals again
print_traversals.call('Rebalanced tree', tree)