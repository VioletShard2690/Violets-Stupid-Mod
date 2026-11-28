SMODS.Suit{key = 'leaves',
    card_key = 'LEAF',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 0 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('007009'),
    lc_colour = HEX('007009'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
SMODS.Suit{key = 'acorns',
    card_key = 'ACORN',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 1 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('603007'),
    lc_colour = HEX('603007'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
SMODS.Suit{key = 'suns',
    card_key = 'SUN',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 2 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('E5FA23'),
    lc_colour = HEX('E5FA23'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
SMODS.Suit{key = 'clouds',
    card_key = 'CLOUD',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 3 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('2CFFDC'),
    lc_colour = HEX('2CFFDC'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
SMODS.Suit{key = 'crowns',
    card_key = 'CROWN',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 4 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('D0AD22'),
    lc_colour = HEX('D0AD22'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
SMODS.Suit{key = 'skulls',
    card_key = 'SKULL',
    hc_atlas = 'suits',
    lc_atlas = 'suits',
    -- hc_ui_atlas = 'hc_ui',
    -- lc_ui_atlas = 'lc_ui',
    pos = { y = 5 },
    ui_pos = { x = 1, y = 0 },
    hc_colour = HEX('696969'), -- i didn't even tried, it just happened to be like this T_T
    lc_colour = HEX('696969'),
    in_pool = function(self, args)
        if args then
            return VSM.ten_suits
        end
        return true
    end
}
