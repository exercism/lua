local house = {}

local subjects = {
  'house that Jack built.',
  'malt that lay in',
  'rat that ate',
  'cat that killed',
  'dog that worried',
  'cow with the crumpled horn that tossed',
  'maiden all forlorn that milked',
  'man all tattered and torn that kissed',
  'priest all shaven and shorn that married',
  'rooster that crowed in the morn that woke',
  'farmer sowing his corn that kept',
  'horse and the hound and the horn that belonged to'
}

local function verse(which)
  local parts = { 'This is' }
  for i = which, 1, -1 do
    table.insert(parts, 'the ' .. subjects[i])
  end
  return table.concat(parts, ' ')
end

house.recite = function(start_verse, end_verse)
  local verses = {}
  for i = start_verse, end_verse do
    table.insert(verses, verse(i))
  end
  return verses
end

return house
