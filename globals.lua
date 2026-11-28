G.C.VSM = {
    BROWN = HEX("895129"),
    MATH = HEX("15E6E2"),
    SOL = HEX("D6099F"),
    DARK_SOL = HEX("A8077D"),
    CONCAT = {
        MULT = HEX("E82382"),
        CHIPS = HEX("20EDAF")
    }
}
local loc_colour_ref = loc_colour
function loc_colour(_c, _default)
    if not G.ARGS.LOC_COLOURS then
        loc_colour_ref()
    end
    G.ARGS.LOC_COLOURS.math = G.C.VSM.MATH
    G.ARGS.LOC_COLOURS.brown = G.C.VSM.BROWN
    G.ARGS.LOC_COLOURS.sol = G.C.VSM.SOL
    G.ARGS.LOC_COLOURS.dark_sol = G.C.VSM.DARK_SOL
    G.ARGS.LOC_COLOURS.concat_mult = G.C.VSM.CONCAT.MULT
    G.ARGS.LOC_COLOURS.concat_chips = G.C.VSM.CONCAT.CHIPS
    return loc_colour_ref(_c, _default)
end
