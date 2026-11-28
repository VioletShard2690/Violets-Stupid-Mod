VSM.booster{key='calc', -- calc is short for calculator
    atlas = 'boosters',
    extra = math.root(math.floor(math.tau + math.pi), math.floor(math.euler)), -- V
    cost = math.round(math.tau + math.ceil(math.euler) - math.floor(math.pi)), -- why there are no numbers T_T
    weight = math.euler / (math.ceil(math.pi) - math.floor(math.euler)), --       ^
    discovered = true,
    name = 'Calculator',
    desc = {
        'Choose {C:attention}#2#{} of up to',
        "{C:attention}#1# {C:math}math{} jokers"
    },
    group = "Calculator",
    kind = 'math',
    card_set = 'math',
    append = 'vsm_calc' -- calc is short for calculator
}
VSM.booster{key = 'oops_pack',
    extra = 3,
    cost = 6,
    weight = 1,
    name = 'Oops! All pack',
    desc = {
        "Choose {C:attention}#2#{} of up to",
        "{C:attention}#1#{} {C:green}Oops!{} Jokers"
    },
    group = "Oops! All pack",
    kind = 'oops',
    card_set = 'Oops!',
    append = 'vsm_oops'
}
