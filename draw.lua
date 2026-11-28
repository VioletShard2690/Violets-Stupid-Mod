if not SMODS.CommandList then SMODS.CommandList = function(def) return true end end -- shhh, don't tell anyone you saw this, it's a secret
local vsm_hypercam_img = nil
local vsm_bsod_img = nil
local original_draw = love.draw
function love.draw()
    original_draw()
    -- hypercam watermark
    if VSM.has_joker('hypercam') and not G.SETTINGS.paused then
        if not vsm_hypercam_img then
            vsm_hypercam_img = VSM.load_image("hypercam_watermark.png")
        end
        if vsm_hypercam_img then
            love.graphics.setColor(1, 1, 1, 1)
            local screen_w, screen_h = love.graphics.getDimensions()
            local img_w = vsm_hypercam_img:getWidth()
            local img_h = vsm_hypercam_img:getHeight()
            local scale_x = screen_w / img_w
            local scale_y = (screen_h / 2) / img_h
            love.graphics.draw(vsm_hypercam_img, 0, screen_h / 2, 0, scale_x, scale_y)
            love.graphics.setColor(1, 1, 1, 1)
        end
    end
    -- bsod
    if VSM.crash_trigger then
        if VSM.cmd_trigger then
            if not vsm_bsod_img then
                vsm_bsod_img = VSM.load_image("cmd_result.png")
            end
        else
            if not vsm_bsod_img then
                vsm_bsod_img = VSM.load_image("crash.png")
            end
        end
        if vsm_bsod_img then
            love.graphics.setColor(1, 1, 1, 1)
            local screen_w, screen_h = love.graphics.getDimensions()
            local img_w = vsm_bsod_img:getWidth()
            local img_h = vsm_bsod_img:getHeight()
            local scale_x = screen_w / img_w
            local scale_y = screen_h / img_h
            love.graphics.draw(vsm_bsod_img, 0, 0, 0, scale_x, scale_y)
            love.graphics.setColor(1, 1, 1, 1)
        end
    end
end
