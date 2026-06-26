# frozen_string_literal: true

module BinarySearchTrees
  # A balanced Binary Search Tree.
  #
  # Builds itself from a numeric array (sorts + dedupes) by recursively
  # splitting around the middle element. All standard BST operations are
  # implemented as tree traversals to maintain O(log n) performance.
  class Tree
    attr_accessor :root

    def initialize(array)
      @array = array
      @root = build_tree(@array)
    end

    # ---------- Build / pretty-print -------------------------------------

    # Build a balanced BST from an array of numerics.
    # Returns the level-0 root Node.
    def build_tree(array)
      return nil if array.empty?

      sorted = array.uniq.sort
      build_tree_recursive(sorted)
    end

    def pretty_print(node = @root, prefix = '', is_left: true)
      return unless node

      pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
      puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
      pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", is_left: true)
    end

    # ---------- Lookup / mutation ----------------------------------------

    def include?(value, node = @root)
      return false if node.nil?

      return true if node.data == value
      return include?(value, node.left) if value < node.data

      include?(value, node.right)
    end

    def insert(value, node = @root)
      new_node = Node.new(value)
      return new_node if node.nil?

      if value < node.data
        node.left = insert(value, node.left)
      elsif value > node.data
        node.right = insert(value, node.right)
      end
      # if equal, do nothing (no duplicates)
      node
    end

    def delete(value, node = @root)
      return nil if node.nil?

      if value < node.data
        node.left = delete(value, node.left)
      elsif value > node.data
        node.right = delete(value, node.right)
      else
        # Found the node to delete
        return node.right if node.left.nil?
        return node.left if node.right.nil?

        # Two children: find in-order successor (min of right subtree)
        successor = find_min(node.right)
        node.data = successor.data
        node.right = delete(successor.data, node.right)
      end
      node
    end

    def find_min(node)
      node = node.left while node.left
      node
    end

    # ---------- Traversals ------------------------------------------------

    # Breadth-first traversal.
    def level_order(node = @root, &block)
      return enum_for(:level_order, node) unless block_given?

      queue = []
      queue << node unless node.nil?

      until queue.empty?
        current = queue.shift
        block.call(current.data)
        queue << current.left if current.left
        queue << current.right if current.right
      end
      self
    end

    def inorder(node = @root, &block)
      return enum_for(:inorder, node) unless block_given?

      return self if node.nil?

      inorder(node.left, &block)
      block.call(node.data)
      inorder(node.right, &block)
      self
    end

    def preorder(node = @root, &block)
      return enum_for(:preorder, node) unless block_given?

      return self if node.nil?

      block.call(node.data)
      preorder(node.left, &block)
      preorder(node.right, &block)
      self
    end

    def postorder(node = @root, &block)
      return enum_for(:postorder, node) unless block_given?

      return self if node.nil?

      postorder(node.left, &block)
      postorder(node.right, &block)
      block.call(node.data)
      self
    end

    # ---------- Height / depth / balance ---------------------------------

    # Height of the node containing `value`: number of edges from that
    # node down to a leaf. nil if not found.
    def height(value)
      node = find_node(value)
      return nil if node.nil?

      height_of(node)
    end

    # Depth of the node containing `value`: number of edges from the root
    # down to that node. nil if not found.
    def depth(value, node = @root, current_depth = 0)
      return nil if node.nil?
      return current_depth if node.data == value

      if value < node.data
        depth(value, node.left, current_depth + 1)
      else
        depth(value, node.right, current_depth + 1)
      end
    end

    def balanced?(node = @root)
      return true if node.nil?

      left_height = height_of(node.left)
      right_height = height_of(node.right)

      return false if (left_height - right_height).abs > 1

      balanced?(node.left) && balanced?(node.right)
    end

    def rebalance
      sorted_values = inorder.to_a
      @root = build_tree(sorted_values)
    end

    # ---------- private-ish helpers --------------------------------------

    private

    def build_tree_recursive(sorted_array)
      return nil if sorted_array.empty?

      mid = sorted_array.length / 2
      root = Node.new(sorted_array[mid])
      root.left = build_tree_recursive(sorted_array[0...mid])
      root.right = build_tree_recursive(sorted_array[(mid + 1)..])
      root
    end

    def find_node(value, node = @root)
      return nil if node.nil?
      return node if node.data == value
      return find_node(value, node.left) if value < node.data

      find_node(value, node.right)
    end

    def height_of(node)
      return -1 if node.nil?

      1 + [height_of(node.left), height_of(node.right)].max
    end
  end
end