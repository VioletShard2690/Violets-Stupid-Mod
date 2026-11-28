VSM = {}

VSM.mod_path = SMODS.current_mod.path

VSM.ORIG_PSEUDORANDOM = pseudorandom

VSM.finger_count = 0

VSM.sol_map = { -- sol stands for Scoring Operator Level
    [-10] = "vsm_crash",
    [-9] = "vsm_niw",
    [-8] = "vsm_ ",
    [-7] = "vsm_root",
    [-6] = "vsm_modulo",
    [-5] = "vsm_67",
    [-4] = "vsm_markiplier",
    [-3] = "vsm_bit_shift_right",
    [-2] = "vsm_divide",
    [-1] = "vsm_subtract",
    [0] = "vsm_equals",
    [1] = "add",
    [2] = "multiply",
    [3] = "vsm_concat",
    [4] = "vsm_bit_shift_left",
    [5] = "exponent",
    [6] = "vsm_scientific",
    [7] = "vsm_win",
}

VSM.dco_rarities = {}

VSM.max_sol_level = 7
VSM.min_sol_level = -10

assert(SMODS.load_file("source/functions.lua"))()

math.euler = 2.718281828459045
math.tau = 2 * math.pi
math.inf = 1/0

assert(SMODS.load_file("globals.lua"))()
assert(SMODS.load_file("draw.lua"))()
local joker_src = NFS.getDirectoryItems(VSM.mod_path .. "source")
for _, file in ipairs(joker_src) do
    assert(SMODS.load_file("source/" .. file))()
end
