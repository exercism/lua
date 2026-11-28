local house = require('house')

describe('house', function()
  it('verse one - the house that jack built', function()
    local expected = { 'This is the house that Jack built.' }
    assert.are.same(expected, house.recite(1, 1))
  end)

  it('verse two - the malt that lay', function()
    local expected = { 'This is the malt that lay in the house that Jack built.' }
    assert.are.same(expected, house.recite(2, 2))
  end)

  it('verse three - the rat that ate', function()
    local expected = { 'This is the rat that ate the malt that lay in the house that Jack built.' }
    assert.are.same(expected, house.recite(3, 3))
  end)

  it('verse four - the cat that killed', function()
    local expected = { 'This is the cat that killed the rat that ate the malt that lay in the house that Jack built.' }
    assert.are.same(expected, house.recite(4, 4))
  end)

  it('verse five - the dog that worried', function()
    local expected = {
      'This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(5, 5))
  end)

  it('verse six - the cow with the crumpled horn', function()
    local expected = {
      'This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(6, 6))
  end)

  it('verse seven - the maiden all forlorn', function()
    local expected = {
      'This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(7, 7))
  end)

  it('verse eight - the man all tattered and torn', function()
    local expected = {
      'This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(8, 8))
  end)

  it('verse nine - the priest all shaven and shorn', function()
    local expected = {
      'This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(9, 9))
  end)

  it('verse 10 - the rooster that crowed in the morn', function()
    local expected = {
      'This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(10, 10))
  end)

  it('verse 11 - the farmer sowing his corn', function()
    local expected = {
      'This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(11, 11))
  end)

  it('verse 12 - the horse and the hound and the horn', function()
    local expected = {
      'This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(12, 12))
  end)

  it('multiple verses', function()
    local expected = {
      'This is the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(4, 8))
  end)

  it('full rhyme', function()
    local expected = {
      'This is the house that Jack built.', --
      'This is the malt that lay in the house that Jack built.', --
      'This is the rat that ate the malt that lay in the house that Jack built.', --
      'This is the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.', --
      'This is the horse and the hound and the horn that belonged to the farmer sowing his corn that kept the rooster that crowed in the morn that woke the priest all shaven and shorn that married the man all tattered and torn that kissed the maiden all forlorn that milked the cow with the crumpled horn that tossed the dog that worried the cat that killed the rat that ate the malt that lay in the house that Jack built.'
    }
    assert.are.same(expected, house.recite(1, 12))
  end)
end)
