local utils = require 'utils'

return {
  module_name = 'house',

  generate_test = function(case)
    local template = [[
      local expected = {
        %s
      }
      assert.are.same(expected, house.recite(%d, %d))]]
    return template:format(table.concat(utils.map(case.expected, utils.stringify), ', --\n'), case.input.startVerse,
                           case.input.endVerse)
  end
}
