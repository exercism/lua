local dnd = require('dnd-character')

describe('dnd-character', function()
  require('assertions')

  describe('ability modifier', function()
    it('ability modifier for score 3 is -4', function()
      assert.equal(-4, dnd.modifier(3))
    end)

    it('ability modifier for score 4 is -3', function()
      assert.equal(-3, dnd.modifier(4))
    end)

    it('ability modifier for score 5 is -3', function()
      assert.equal(-3, dnd.modifier(5))
    end)

    it('ability modifier for score 6 is -2', function()
      assert.equal(-2, dnd.modifier(6))
    end)

    it('ability modifier for score 7 is -2', function()
      assert.equal(-2, dnd.modifier(7))
    end)

    it('ability modifier for score 8 is -1', function()
      assert.equal(-1, dnd.modifier(8))
    end)

    it('ability modifier for score 9 is -1', function()
      assert.equal(-1, dnd.modifier(9))
    end)

    it('ability modifier for score 10 is 0', function()
      assert.equal(0, dnd.modifier(10))
    end)

    it('ability modifier for score 11 is 0', function()
      assert.equal(0, dnd.modifier(11))
    end)

    it('ability modifier for score 12 is +1', function()
      assert.equal(1, dnd.modifier(12))
    end)

    it('ability modifier for score 13 is +1', function()
      assert.equal(1, dnd.modifier(13))
    end)

    it('ability modifier for score 14 is +2', function()
      assert.equal(2, dnd.modifier(14))
    end)

    it('ability modifier for score 15 is +2', function()
      assert.equal(2, dnd.modifier(15))
    end)

    it('ability modifier for score 16 is +3', function()
      assert.equal(3, dnd.modifier(16))
    end)

    it('ability modifier for score 17 is +3', function()
      assert.equal(3, dnd.modifier(17))
    end)

    it('ability modifier for score 18 is +4', function()
      assert.equal(4, dnd.modifier(18))
    end)
  end)

  it('random ability is within range', function()
    for _ = 1, 100 do
      local score = dnd.ability()
      assert.equal('integer', math.type(score))
      assert.lteq(3, score)
      assert.lteq(score, 18)
    end
  end)

  it('random character is valid', function()
    local character = dnd.Character:new('Alice')

    assert.lteq(3, character.strength)
    assert.lteq(character.strength, 18)

    assert.lteq(3, character.dexterity)
    assert.lteq(character.dexterity, 18)

    assert.lteq(3, character.constitution)
    assert.lteq(character.constitution, 18)

    assert.lteq(3, character.intelligence)
    assert.lteq(character.intelligence, 18)

    assert.lteq(3, character.wisdom)
    assert.lteq(character.wisdom, 18)

    assert.lteq(3, character.charisma)
    assert.lteq(character.charisma, 18)

    assert.equal(10 + dnd.modifier(character.constitution), character.hitpoints)
  end)

  it('each ability is only calculated once', function()
    local character = dnd.Character:new('Alice')

    assert.equal(character.strength, character.strength)
    assert.equal(character.dexterity, character.dexterity)
    assert.equal(character.constitution, character.constitution)
    assert.equal(character.intelligence, character.intelligence)
    assert.equal(character.wisdom, character.wisdom)
    assert.equal(character.charisma, character.charisma)
  end)
end)
