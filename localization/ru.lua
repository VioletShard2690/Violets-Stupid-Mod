return { -- adding rubles to the game
    descriptions={
        Back={
            b_yellow={
                name="Желтая колода",
                text={
                    "Начинайте с",
                    "дополнительными {C:money}₽#1#",
                }
            },
            b_green={
                name="Зеленая колода",
                text={
                    "В конце каждого раунда:",
                    "{C:money}₽#1#{s:0.85} за каждую оставшуюся {C:blue}руку",
                    "{C:money}₽#2#{s:0.85} за каждый оставшийся {C:red}сброс",
                    "Без набора {C:attention}процентов",
                }
            },
        }
    },
    misc={
        dictionary={
            ["$"]="₽"
        }
    }
}