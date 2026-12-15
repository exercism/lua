local utils = require 'utils'

-- The order of a node's children is not significant (the canonical data does
-- not preserve it), so expected trees are rendered with their children sorted
-- (to make generation stable) and the spec sorts the actual tree's children
-- before comparing.
local function render_tree(node, sorted)
  local label = utils.stringify(node.label)

  if not node.children then
    return ('{ %s }'):format(label)
  end

  local children = { table.unpack(node.children) }
  if sorted then
    table.sort(children, function(a, b)
      return a.label < b.label
    end)
  end

  local rendered = utils.map(children, function(child)
    return render_tree(child, sorted)
  end)
  return ('{ %s, { %s } }'):format(label, table.concat(rendered, ', '))
end

local function render_path(path)
  return '{ ' .. table.concat(utils.map(path, utils.stringify), ', ') .. ' }'
end

return {
  module_name = 'pov',

  test_helpers = [[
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
  ]],

  generate_test = function(case)
    local input = case.input
    local tree = 'local tree = ' .. render_tree(input.tree)

    local call
    if case.property == 'fromPov' then
      call = ('pov.pov_from(%s).of(tree)'):format(utils.stringify(input.from))
    else
      call = ('pov.path_from(%s).to(%s).of(tree)'):format(utils.stringify(input.from), utils.stringify(input.to))
    end

    if case.expected == nil then
      local template = [[
        %s
        assert.has_error(function()
          %s
        end)]]
      return template:format(tree, call)
    end

    if case.property == 'fromPov' then
      local template = [[
        %s
        local expected = %s
        assert.same(expected, with_sorted_children(%s))]]
      return template:format(tree, render_tree(case.expected, true), call)
    end

    local template = [[
      %s
      local expected = %s
      assert.same(expected, %s)]]
    return template:format(tree, render_path(case.expected), call)
  end
}
