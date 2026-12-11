G.C.VSM = {
    BROWN = HEX("895129"),
    MATH = HEX("15E6E2"),
    SOL = HEX("D6099F"),
    DARK_SOL = HEX("A8077D"),
    CONCAT = {
        MULT = HEX("E82382"),
        CHIPS = HEX("20EDAF")
    },
    FS_REQ = HEX("9ABC00"), -- Flush/Straight REQuirement
    RARITIES = {},
    BLACK = HEX("000000"),
    GAMBLE = HEX("FF7700"),
    PINK = HEX("FF00FF")
}
G.C.VSM.GAMBLE_PROB = SMODS.Gradient{key = 'gamble_prob',
    colours = {
        G.C.VSM.GAMBLE,
        G.C.GREEN
    },
    cycle = 2.5
}
G.C.VSM.BALANCE_PERCENT = SMODS.Gradient{key = 'balance_percent',
    colours = {
        G.C.PURPLE,
        HEX("EC82CA"),
        G.C.PURPLE,
        G.C.VSM.PINK
    },
    cycle = 5
}
local loc_colour_ref = loc_colour
function loc_colour(_c, _default)
    if not G.ARGS.LOC_COLOURS then
        loc_colour_ref()
    end
    G.ARGS.LOC_COLOURS.vsm_math = G.C.VSM.MATH
    G.ARGS.LOC_COLOURS.vsm_brown = G.C.VSM.BROWN
    G.ARGS.LOC_COLOURS.vsm_sol = G.C.VSM.SOL
    G.ARGS.LOC_COLOURS.vsm_dark_sol = G.C.VSM.DARK_SOL
    G.ARGS.LOC_COLOURS.vsm_concat_mult = G.C.VSM.CONCAT.MULT
    G.ARGS.LOC_COLOURS.vsm_concat_chips = G.C.VSM.CONCAT.CHIPS
    G.ARGS.LOC_COLOURS.vsm_fs_req = G.C.VSM.FS_REQ
    G.ARGS.LOC_COLOURS.vsm_black = G.C.VSM.BLACK
    G.ARGS.LOC_COLOURS.vsm_gamble = G.C.VSM.GAMBLE
    G.ARGS.LOC_COLOURS.vsm_gamble_prob = G.C.VSM.GAMBLE_PROB
    G.ARGS.LOC_COLOURS.vsm_balance_percent = G.C.VSM.BALANCE_PERCENT
    return loc_colour_ref(_c, _default)
end