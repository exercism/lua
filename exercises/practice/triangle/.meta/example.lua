local triangle = {}

local function valid(a, b, c)
  local sides = { a, b, c }
  table.sort(sides)
  return sides[1] > 0 and sides[1] + sides[2] >= sides[3]
end

local function matching_sides(a, b, c)
  local sides = { a, b, c }
  table.sort(sides)
  if sides[1] == sides[2] and sides[2] == sides[3] then
    return 3
  elseif sides[1] == sides[2] or sides[2] == sides[3] then
    return 2
  else
    return 0
  end
end

function triangle.is_scalene(a, b, c)
  return valid(a, b, c) and matching_sides(a, b, c) == 0
end

function triangle.is_isosceles(a, b, c)
  return valid(a, b, c) and matching_sides(a, b, c) >= 2
end

function triangle.is_equilateral(a, b, c)
  return valid(a, b, c) and matching_sides(a, b, c) == 3
end

return triangle
