local alphametics = require('alphametics')

describe('alphametics', function()
  it('puzzle with three letters', function()
    local actual = alphametics.solve('I + BB == ILL')
    local expected = { B = 9, I = 1, L = 0 }
    assert.same(expected, actual)
  end)

  it('solution must have unique value for each letter', function()
    assert.is_nil(alphametics.solve('A == B'))
  end)

  it('leading zero solution is invalid', function()
    assert.is_nil(alphametics.solve('ACA + DD == BD'))
  end)

  it('puzzle with two digits final carry', function()
    local actual = alphametics.solve('A + A + A + A + A + A + A + A + A + A + A + B == BCC')
    local expected = { A = 9, B = 1, C = 0 }
    assert.same(expected, actual)
  end)

  it('puzzle with four letters', function()
    local actual = alphametics.solve('AS + A == MOM')
    local expected = { A = 9, M = 1, O = 0, S = 2 }
    assert.same(expected, actual)
  end)

  it('puzzle with six letters', function()
    local actual = alphametics.solve('NO + NO + TOO == LATE')
    local expected = { A = 0, E = 2, L = 1, N = 7, O = 4, T = 9 }
    assert.same(expected, actual)
  end)

  it('puzzle with seven letters', function()
    local actual = alphametics.solve('HE + SEES + THE == LIGHT')
    local expected = { E = 4, G = 2, H = 5, I = 0, L = 1, S = 9, T = 7 }
    assert.same(expected, actual)
  end)

  it('puzzle with eight letters', function()
    local actual = alphametics.solve('SEND + MORE == MONEY')
    local expected = { D = 7, E = 5, M = 1, N = 6, O = 0, R = 8, S = 9, Y = 2 }
    assert.same(expected, actual)
  end)
end)
