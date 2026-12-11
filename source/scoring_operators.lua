-- if scoring operator is blu, it means its wip
SMODS.Scoring_Calculation{key = "divide",
    func = function(self, chips, mult, flames)
        if chips == 0 then return 0 end
        return chips / mult
    end,
    text = '/'
}
SMODS.Scoring_Calculation{key = "subtract",
    func = function(self, chips, mult, flames) return chips - mult end,
    text = '-'
}
SMODS.Scoring_Calculation{key = "equals",
    func = function(self, chips, mult, flames) return mult end,
    text = '='
}
SMODS.Scoring_Calculation{key = "bit_shift_right",
    func = function(self, chips, mult, flames) return chips / (2 ^ mult) end,
    text = '>>'
}
SMODS.Scoring_Calculation{key = "bit_shift_left",
    func = function(self, chips, mult, flames) return chips * (2 ^ mult) end,
    text = '<<'
}
SMODS.Scoring_Calculation{key = "modulo",
    func = function(self, chips, mult, flames) 
        if mult == 0  or chips == 0 then return 0 end
        return chips % mult
    end,
    text = '%'
}
SMODS.Scoring_Calculation{key = "concat",
    func = function(self, chips, mult, flames)
        return chips + VSM.concat(chips, mult)
    end,
    text = '||',
    colour = G.C.VSM.CONCAT.MULT
}
SMODS.Scoring_Calculation{key = "scientific",
    func = function(self, chips, mult, flames) return chips * 10 ^ mult end,
    text = 'e'
}
SMODS.Scoring_Calculation{key = "crash",
    func = function(self, chips, mult, flames)
        if chips > 0 or mult > 0 then
            VSM.crash()
        end
    end,
    text = 'CRASH'
}
SMODS.Scoring_Calculation{key = "67",
    func = function(self, chips, mult, flames)
        return 67
    end,
    text = '67'
}
SMODS.Scoring_Calculation{key = "markiplier",
    func = function(self, chips, mult, flames)
        return 87
    end,
    text = 'hello everyone my name is markiplier'
}
SMODS.Scoring_Calculation{key = "root",
    func = function(self, chips, mult, flames)
        return math.root(mult, chips)
    end,
    text = 'ROOT' -- i tried radical but it doesn't show up
}
SMODS.Scoring_Calculation{key = " ",
    func = function(self, chips, mult, flames)
        return 0
    end,
    text = '                                                                                                                                                                                                            '
}
SMODS.Scoring_Calculation{key = "win",
    func = function(self, chips, mult, flames)
        return math.inf
    end,
    text = 'WIN'
}
SMODS.Scoring_Calculation{key = "niw",
    func = function(self, chips, mult, flames)
        return math.negate(math.inf)
    end,
    text = 'NIW'
}
SMODS.Scoring_Calculation{key = "less",
    func = function(self, chips, mult, flames)
        if chips < mult then
            return 1
        end
        return 0
    end,
    text = '<'
}
SMODS.Scoring_Calculation{key = "loq",
    func = function(self, chips, mult, flames)
        if chips <= mult then
            return 1
        end
        return 0
    end,
    text = '<='
}
SMODS.Scoring_Calculation{key = "more",
    func = function(self, chips, mult, flames)
        if chips > mult then
            return 1
        end
        return 0
    end,
    text = '>'
}
SMODS.Scoring_Calculation{key = "moq",
    func = function(self, chips, mult, flames)
        if chips >= mult then
            return 1
        end
        return 0
    end,
    text = '>='
}
SMODS.Scoring_Calculation{key = "eq",
    func = function(self, chips, mult, flames)
        if chips == mult then
            return 1
        end
        return 0
    end,
    text = '=='
}
SMODS.Scoring_Calculation{key = "neq",
    func = function(self, chips, mult, flames)
        if chips ~= mult then
            return 1
        end
        return 0
    end,
    text = '~!='
}
SMODS.Scoring_Calculation{key = "nil",
    func = function(self, chips, mult, flames)
        return chips
    end,
    text = 'nil'
}
SMODS.Scoring_Calculation{key = "alt_bit_shift_right",
    func = function(self, chips, mult, flames)
        return chips - 2 ^ mult
    end,
    text = '>>>'
}
SMODS.Scoring_Calculation{key = "alt_bit_shift_left",
    func = function(self, chips, mult, flames)
        return chips + 2 ^ mult
    end,
    text = '<<<'
}