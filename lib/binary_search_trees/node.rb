# frozen_string_literal: true

module BinarySearchTrees
  # Represents a single node in a binary search tree.
  class Node
    include Comparable

    attr_accessor :data, :left, :right

    def initialize(data, left = nil, right = nil)
      @data = data
      @left = left
      @right = right
    end
  end
end