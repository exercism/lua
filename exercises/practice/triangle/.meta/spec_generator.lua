return {
  module_name = 'triangle',

  generate_test = function(case)
    local template = 'assert.is_%s(triangle.is_%s(%s))'
    return template:format(case.expected, case.property, table.concat(case.input.sides, ', '))
  end
}
