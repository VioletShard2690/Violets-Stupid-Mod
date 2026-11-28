SMODS.Achievement{key = "dahcotohp",
    loc_txt = {
        name = "dahcotohP",
        description = {
            "have dahC gnignaH and hpargotohP",
            "at the exact same time"
        }
    },
    bypass_all_unlocked = true,
    hidden_text = true,
    unlock_condition = function(self, args)
        if VSM.has_joker('hpargotohp') and VSM.has_joker('dahc_gnignah') then return true end
    end
}
SMODS.Achievement{key = "gigachad",
    loc_txt = {
        name = "Gigachad",
        description = {
            "have dahcotohP and Photochad",
            "at the exact same time"
        }
    },
    bypass_all_unlocked = true,
    hidden_text = true,
    unlock_condition = function(self, args)
        if VSM.has_joker('hpargotohp') and VSM.has_joker('dahc_gnignah')
        and VSM.has_joker('photograph', '') and VSM.has_joker('hanging_chad', '')
        then return true end
    end
}
SMODS.Achievement{key = "gd_reference",
    loc_txt = {
        name = "Ultimate Destruction",
        description = {
            "reach max sol without",
            "using Ascended Deck"
        }
    },
    bypass_all_unlocked = true,
    unlock_condition = function(self, args)
        if G.GAME.vsm_sol >= 7 and not G.GAME.ascended_deck_applied then return true end
    end
}
SMODS.Achievement{key = "big_boi",
    loc_txt = {
        name = "Big Boi",
        description = {
            "Obtain Small Joker"
        }
    },
    bypass_all_unlocked = true,
    hidden_name = false,
    hidden_text = true,
    unlock_condition = function(self, args)
      return args.type == "vsm_big_boi"
    end
}
SMODS.Achievement{key = "all_naneinf",
    loc_txt = {
        name = "Oops! All naneinf",
        description = {
            "Hit naneinf value on",
            "all listed probabilities"
        }
    },
    bypass_all_unlocked = true,
    hidden_text = true,
    unlock_condition = function(self, args)
        if G.GAME and G.GAME.probabilities
        and G.GAME.probabilities.normal
        and G.GAME.probabilities.normal >= 2^1024
        then return true end
    end
}
SMODS.Achievement{key = "actual_nothing",
    loc_txt = {
        name = "Actual nothing!",
        description = {
            "Not trigger socks in butterfly",
            "with leaf out lighter",
            "chance 328 times in a row"
        }
    },
    bypass_all_unlocked = true,
    hidden_name = false,
    hidden_text = true,
    unlock_condition = function(self, args)
        return args.type == 'vsm_actual_nothing'
    end
}
SMODS.Achievement{key = "divide_0",
    loc_txt = {
        name = "Dividing by 0",
        description = {
            "Hit -naneinf value on",
            "all listed probabilities"
        }
    },
    bypass_all_unlocked = true,
    unlock_condition = function(self, args)
        if G.GAME and G.GAME.probabilities
        and G.GAME.probabilities.normal
        and G.GAME.probabilities.normal <= math.negate(2^1024)
        then return true end
    end
}
SMODS.Achievement{key = "other_way",
    loc_txt = {
        name = "The Other Way!",
        description = {
            "Sell Oops! I forgot the cube while",
            "you have Oops! I found the missing cube"
        }
    },
    bypass_all_unlocked = true,
    unlock_condition = function(self, args)
      return args.type == "vsm_other_way"
    end
}
SMODS.Achievement{key = "n1_greg_fan",
    loc_txt = {
        name = "#1 Greg Fan",
        description = {
            "Turn every card in your",
            "deck into Gregs"
        }
    },
    bypass_all_unlocked = true,
    hidden_name = false,
    hidden_text = true,
    unlock_condition = function(self, args)
        if G.playing_cards and #G.playing_cards > 0 then
            local greg_count = 0
            for k, v in pairs(G.playing_cards) do 
                if v.config and v.config.center and v.config.center.key == 'm_vsm_greg' then
                    greg_count = greg_count + 1
                end
            end
            if greg_count == #G.playing_cards then
                return true
            end
        end
    end
}
SMODS.Achievement{key = "super_banana_deck",
    loc_txt = {
        name = "Super Banana Deck",
        description = {
            "trigger 10^-52 chance so all cards",
            "in your banana deck got turned",
            "into a cavendishes instead"
        }
    },
    bypass_all_unlocked = true,
    hidden_name = false,
    hidden_text = true,
    unlock_condition = function(self, args)
        return args.type == "vsm_cavendish_deck"
    end
}
