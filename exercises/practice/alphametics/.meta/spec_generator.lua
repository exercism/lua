local utils = require 'utils'

local function render_solution(solution)
  local letters = {}
  for letter in pairs(solution) do
    table.insert(letters, letter)
  end
  table.sort(letters)

  local assignments = utils.map(letters, function(letter)
    return ('%s = %d'):format(letter, solution[letter])
  end)
  return '{ ' .. table.concat(assignments, ', ') .. ' }'
end

return {
  module_name = 'alphametics',

  generate_test = function(case)
    local puzzle = utils.stringify(case.input.puzzle)

    if case.expected == nil then
      return ('assert.is_nil(alphametics.solve(%s))'):format(puzzle)
    end

    local template = [[
      local actual = alphametics.solve(%s)
      local expected = %s
      assert.same(expected, actual)]]
    return template:format(puzzle, render_solution(case.expected))
  end
}
