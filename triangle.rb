# Triangle Project Code.

# Triangle analyzes the lengths of the sides of a triangle
# (represented by a, b and c) and returns the type of triangle.
#
# It returns:
#   :equilateral  if all sides are equal
#   :isosceles    if exactly 2 sides are equal
#   :scalene      if no sides are equal
#
# The tests for this method can be found in
#   about_triangle_project.rb
# and
#   about_triangle_project_2.rb
#
def triangle(a, b, c)
  # Validate that the triangle is valid:
  sides = [a, b, c].sort

  # Each side must have length greater than zero:
  # raise TriangleError if sides.min <= 0

  # Each side must be less than the sum of the two others:
  # sides.each_index do |side_idx|
  #   sum = (sides[(side_idx - 1) % 3] + sides[(side_idx + 1) % 3])
  #   raise TriangleError if sides[side_idx] >= sum
  # end

  # Equivalently:
  raise TriangleError unless sides[-1] < sides.sum / 2.0
  # That is to say, the longest side length is less than the semiperimeter.
  # (See: https://en.wikipedia.org/wiki/Triangle_inequality)

  # If the longest and shortest side have equal length, it must be equilateral.
  return :equilateral if sides[-1] == sides[0]

  # Compare instead to the "other" (not longest or shortest) side to work out 
  # iscoscelesness:
  return :isosceles if (sides[1] == sides[0]) || (sides[1] == sides[-1])

  :scalene
end

# Error class used in part 2.  No need to change this code.
class TriangleError < StandardError
end
