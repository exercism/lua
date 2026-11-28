local pov = require('pov')

describe('pov', function()
  -- The order of a node's children is not significant
  local function with_sorted_children(node)
    local label, children = node[1], node[2]
    if not children then
      return { label }
    end

    local sorted = {}
    for i, child in ipairs(children) do
      sorted[i] = with_sorted_children(child)
    end
    table.sort(sorted, function(a, b)
      return a[1] < b[1]
    end)
    return { label, sorted }
  end

  describe('reroot a tree so that its root is the specified node.', function()
    it('results in the same tree if the input tree is a singleton', function()
      local tree = { 'x' }
      local expected = { 'x' }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('can reroot a tree with a parent and one sibling', function()
      local tree = { 'parent', { { 'x' }, { 'sibling' } } }
      local expected = { 'x', { { 'parent', { { 'sibling' } } } } }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('can reroot a tree with a parent and many siblings', function()
      local tree = { 'parent', { { 'a' }, { 'x' }, { 'b' }, { 'c' } } }
      local expected = { 'x', { { 'parent', { { 'a' }, { 'b' }, { 'c' } } } } }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('can reroot a tree with new root deeply nested in tree', function()
      local tree = { 'level-0', { { 'level-1', { { 'level-2', { { 'level-3', { { 'x' } } } } } } } } }
      local expected = { 'x', { { 'level-3', { { 'level-2', { { 'level-1', { { 'level-0' } } } } } } } } }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('moves children of the new root to same level as former parent', function()
      local tree = { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } } } }
      local expected = { 'x', { { 'kid-0' }, { 'kid-1' }, { 'parent' } } }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('can reroot a complex tree with cousins', function()
      local tree = {
        'grandparent',
        {
          { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } }, { 'sibling-0' }, { 'sibling-1' } } },
          { 'uncle', { { 'cousin-0' }, { 'cousin-1' } } }
        }
      }
      local expected = {
        'x',
        {
          { 'kid-0' },
          { 'kid-1' },
          {
            'parent',
            { { 'grandparent', { { 'uncle', { { 'cousin-0' }, { 'cousin-1' } } } } }, { 'sibling-0' }, { 'sibling-1' } }
          }
        }
      }
      assert.same(expected, with_sorted_children(pov.pov_from('x').of(tree)))
    end)

    it('errors if target does not exist in a singleton tree', function()
      local tree = { 'x' }
      assert.has_error(function()
        pov.pov_from('nonexistent').of(tree)
      end)
    end)

    it('errors if target does not exist in a large tree', function()
      local tree = { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } }, { 'sibling-0' }, { 'sibling-1' } } }
      assert.has_error(function()
        pov.pov_from('nonexistent').of(tree)
      end)
    end)
  end)

  describe('given two nodes, find the path between them', function()
    it('can find path to parent', function()
      local tree = { 'parent', { { 'x' }, { 'sibling' } } }
      local expected = { 'x', 'parent' }
      assert.same(expected, pov.path_from('x').to('parent').of(tree))
    end)

    it('can find path to sibling', function()
      local tree = { 'parent', { { 'a' }, { 'x' }, { 'b' }, { 'c' } } }
      local expected = { 'x', 'parent', 'b' }
      assert.same(expected, pov.path_from('x').to('b').of(tree))
    end)

    it('can find path to cousin', function()
      local tree = {
        'grandparent',
        {
          { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } }, { 'sibling-0' }, { 'sibling-1' } } },
          { 'uncle', { { 'cousin-0' }, { 'cousin-1' } } }
        }
      }
      local expected = { 'x', 'parent', 'grandparent', 'uncle', 'cousin-1' }
      assert.same(expected, pov.path_from('x').to('cousin-1').of(tree))
    end)

    it('can find path not involving root', function()
      local tree = { 'grandparent', { { 'parent', { { 'x' }, { 'sibling-0' }, { 'sibling-1' } } } } }
      local expected = { 'x', 'parent', 'sibling-1' }
      assert.same(expected, pov.path_from('x').to('sibling-1').of(tree))
    end)

    it('can find path from nodes other than x', function()
      local tree = { 'parent', { { 'a' }, { 'x' }, { 'b' }, { 'c' } } }
      local expected = { 'a', 'parent', 'c' }
      assert.same(expected, pov.path_from('a').to('c').of(tree))
    end)

    it('errors if destination does not exist', function()
      local tree = { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } }, { 'sibling-0' }, { 'sibling-1' } } }
      assert.has_error(function()
        pov.path_from('x').to('nonexistent').of(tree)
      end)
    end)

    it('errors if source does not exist', function()
      local tree = { 'parent', { { 'x', { { 'kid-0' }, { 'kid-1' } } }, { 'sibling-0' }, { 'sibling-1' } } }
      assert.has_error(function()
        pov.path_from('nonexistent').to('x').of(tree)
      end)
    end)
  end)
end)
