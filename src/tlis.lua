function shoot()
    if not enemies or #enemies == 0 then return end
    local bullet = body_class.new(player.x + (player.width / 2), player.y, 1, 2, 16)
    bullet.speed.y = -1
    add(bullets, bullet)
end

function _init()
    player = body_class.new(64, 118, 6, 6, 0)
    bullets = {}
    event_class.new(1, shoot, true)

    bullet_up = {}
    add(bullet_up, body_class.new(12, 8, 8, 7, 24))

    army_up = {}
    add(army_up, body_class.new(108, 8, 8, 7, 25))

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

        for enemy in all(enemies) do
            if intersect(bullet, enemy) then
                del(enemies, enemy)
                del(bullets, bullet)
                break
            end
        end
    end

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
    for up in all(army_up) do draw(up) end
    for up in all(bullet_up) do draw(up) end
    for bullet in all(bullets) do draw(bullet) end
    draw(player)
end
