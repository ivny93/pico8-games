function shoot()
    local bullet = body_class.new(player.x + (player.width / 2), player.y, 1, 2, 16)
    bullet.speed.y = -1
    add(bullets, bullet)
end

function add_bullet_up()
    local powerup = body_class.new(8, 8, 16, 9, 22)
    powerup.life = 999
    function powerup:on_hit()
        self.life -= 1
        if self.life == 0 then
            shoot_event.time_gap -= 0.3
            return true
        end
        return false
    end
    add(powerups, powerup)
end

function add_army_up()
    local powerup = body_class.new(104, 8, 16, 9, 24)
    powerup.life = 10
    function powerup:on_hit()
        self.life -= 1
        if self.life == 0 then
            shoot_event.time_gap -= 0.3
            return true
        end
        return false
    end
    add(powerups, powerup)
end

function _init()
    player = body_class.new(64, 118, 6, 6, 0)
    bullets = {}
    shoot_event = event_class.new(1, shoot, true)

    blocks = {
        rect_class.new(24, 96, 8, 8),
        rect_class.new(96, 96, 8, 8)
    }
    for block in all(blocks) do
        block.on_hit = function() return false end
    end

    powerups = {}
    add_army_up()
    add_bullet_up()

    enemies = {}
    add(enemies, body_class.new(40, 20, 4, 4, 32))
    add(enemies, body_class.new(50, 20, 4, 4, 32))
    add(enemies, body_class.new(60, 32, 4, 4, 32))
    add(enemies, body_class.new(70, 20, 4, 4, 32))
    add(enemies, body_class.new(80, 20, 4, 4, 32))
    add(enemies, body_class.new(90, 20, 4, 4, 32))
end

function _update()
    event_class.check()
    for bullet in all(bullets) do
        bullet.y += bullet.speed.y
        if bullet.y <= 0 then del(bullets, bullet) end

        local check_hit = function(list)
            for item in all(list) do
                if intersect(bullet, item) then
                    if item.on_hit then
                        if item:on_hit() then del(list, item) end
                    else
                        del(list, item)
                    end
                    return true
                end
            end
            return false            
        end
        local hit = check_hit(blocks) or check_hit(powerups) or check_hit(enemies)
        if hit then del(bullets, bullet) end
    end
    if not enemies or #enemies == 0 then shoot_event.repeated = false end

   if btn(⬅️) and player.x > 8 then player.x -= 2
   elseif btn(➡️) and player.x + player.width < 120 then player.x += 2 end
end

function draw(body)
    spr(body.sprite, body.x, body.y, body.width / 8, body.height / 8)
end

function _draw()
    map(0, 0)
    for enemy in all(enemies) do
        draw(enemy)
    end
    for powerup in all(powerups) do
        draw(powerup)
        print(
            powerup.life,
            powerup.x + (function()
                if powerup.life > 99 then return 2
                elseif powerup.life > 9 then return 4
                else return 6 end
            end)(),
            powerup.y + 2,
            7
        )
    end
    for bullet in all(bullets) do draw(bullet) end
    draw(player)
end
