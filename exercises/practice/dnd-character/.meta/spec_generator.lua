-- The canonical data describes the properties of randomly generated values as
-- expression strings, so those tests are written by hand here. The abilities
-- to check are still taken from the canonical data, in this order.
local abilities = { 'strength', 'dexterity', 'constitution', 'intelligence', 'wisdom', 'charisma' }

local function for_each_expected_ability(expected, template)
  local lines = {}
  for _, ability in ipairs(abilities) do
    if expected[ability] then
      table.insert(lines, (template:gsub('ABILITY', ability)))
    end
  end
  return lines
end

local function generate_character_test(case)
  local lines = { "local character = dnd.Character:new('Alice')" }
  local template

  if case.expected.hitpoints then
    template = [[

      assert.lteq(3, character.ABILITY)
      assert.lteq(character.ABILITY, 18)]]
  else
    template = 'assert.equal(character.ABILITY, character.ABILITY)'
    table.insert(lines, '')
  end

  for _, line in ipairs(for_each_expected_ability(case.expected, template)) do
    table.insert(lines, line)
  end

  if case.expected.hitpoints then
    table.insert(lines, '')
    table.insert(lines, 'assert.equal(10 + dnd.modifier(character.constitution), character.hitpoints)')
  end

  return table.concat(lines, '\n')
end

return {
  module_name = 'dnd',

  test_helpers = [[
    require('assertions')
  ]],

  generate_test = function(case)
    if case.property == 'modifier' then
      return ('assert.equal(%d, dnd.modifier(%d))'):format(case.expected, case.input.score)
    end

    if case.property == 'ability' then
      return [[
        for _ = 1, 100 do
          local score = dnd.ability()
          assert.equal('integer', math.type(score))
          assert.lteq(3, score)
          assert.lteq(score, 18)
        end]]
    end

    return generate_character_test(case)
  end
}
