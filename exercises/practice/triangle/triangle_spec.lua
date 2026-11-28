local triangle = require('triangle')

describe('triangle', function()
  describe('equilateral triangle', function()
    it('all sides are equal', function()
      assert.is_true(triangle.is_equilateral(2, 2, 2))
    end)

    it('any side is unequal', function()
      assert.is_false(triangle.is_equilateral(2, 3, 2))
    end)

    it('no sides are equal', function()
      assert.is_false(triangle.is_equilateral(5, 4, 6))
    end)

    it('all zero sides is not a triangle', function()
      assert.is_false(triangle.is_equilateral(0, 0, 0))
    end)

    it('sides may be floats', function()
      assert.is_true(triangle.is_equilateral(0.5, 0.5, 0.5))
    end)
  end)

  describe('isosceles triangle', function()
    it('last two sides are equal', function()
      assert.is_true(triangle.is_isosceles(3, 4, 4))
    end)

    it('first two sides are equal', function()
      assert.is_true(triangle.is_isosceles(4, 4, 3))
    end)

    it('first and last sides are equal', function()
      assert.is_true(triangle.is_isosceles(4, 3, 4))
    end)

    it('equilateral triangles are also isosceles', function()
      assert.is_true(triangle.is_isosceles(4, 4, 4))
    end)

    it('no sides are equal', function()
      assert.is_false(triangle.is_isosceles(2, 3, 4))
    end)

    it('first triangle inequality violation', function()
      assert.is_false(triangle.is_isosceles(1, 1, 3))
    end)

    it('second triangle inequality violation', function()
      assert.is_false(triangle.is_isosceles(1, 3, 1))
    end)

    it('third triangle inequality violation', function()
      assert.is_false(triangle.is_isosceles(3, 1, 1))
    end)

    it('sides may be floats', function()
      assert.is_true(triangle.is_isosceles(0.5, 0.4, 0.5))
    end)
  end)

  describe('scalene triangle', function()
    it('no sides are equal', function()
      assert.is_true(triangle.is_scalene(5, 4, 6))
    end)

    it('all sides are equal', function()
      assert.is_false(triangle.is_scalene(4, 4, 4))
    end)

    it('first and second sides are equal', function()
      assert.is_false(triangle.is_scalene(4, 4, 3))
    end)

    it('first and third sides are equal', function()
      assert.is_false(triangle.is_scalene(3, 4, 3))
    end)

    it('second and third sides are equal', function()
      assert.is_false(triangle.is_scalene(4, 3, 3))
    end)

    it('may not violate triangle inequality', function()
      assert.is_false(triangle.is_scalene(7, 3, 2))
    end)

    it('sides may be floats', function()
      assert.is_true(triangle.is_scalene(0.5, 0.4, 0.6))
    end)
  end)
end)
