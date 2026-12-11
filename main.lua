VSM = VSM or {

    mod_path = SMODS.current_mod.path,

    ORIG_PSEUDORANDOM = pseudorandom,

    RGB_EDITIONS = { 'foil', 'holo', 'polychrome', 'negative' },

    wip_text = '{C:red}WIP{}',

    sol_map = { -- sol stands for Scoring Operator Level
        [-18] = "vsm_crash",
        [-17] = "vsm_niw",
        [-16] = "vsm_ ",
        [-15] = "vsm_eq",
        [-14] = "vsm_more",
        [-13] = "vsm_moq",
        [-12] = "vsm_less",
        [-11] = "vsm_loq",
        [-10] = "vsm_neq",
        [-9] = "vsm_root",
        [-8] = "vsm_modulo",
        [-7] = "vsm_67",
        [-6] = "vsm_markiplier",
        [-5] = "vsm_bit_shift_right",
        [-4] = "vsm_divide",
        [-3] = "vsm_alt_bit_shift_right",
        [-2] = "vsm_subtract",
        [-1] = "vsm_nil",
        [0] = "vsm_equals",
        [1] = "add",
        [2] = "vsm_alt_bit_shift_left",
        [3] = "multiply",
        [4] = "vsm_concat",
        [5] = "vsm_bit_shift_left",
        [6] = "exponent",
        [7] = "vsm_scientific",
        [8] = "vsm_win",
    },

    dco_rarities = {},
    gamble_keys = {},

    max_sol_level = 8,
    min_sol_level = -18
}

assert(SMODS.load_file("source/functions.lua"))()

math.euler = 2.718281828459045 -- for absolutly no
math.tau = 2 * math.pi -- reason at all
math.inf = 1/0

assert(SMODS.load_file("globals.lua"))()
assert(SMODS.load_file("draw.lua"))()
local joker_src = NFS.getDirectoryItems(VSM.mod_path .. "source")
for _, file in ipairs(joker_src) do
    assert(SMODS.load_file("source/" .. file))()
end