function _init()
    player = body_class.new(64, 118, 6, 6, 0)
    bullets = {}
    event_class.new(1, shoot, true)
end

function shoot()
    local bullet = body_class.new(player.x + (player.width / 2), player.y, 1, 2, 16)
    bullet.speed.y = -1
    add(bullets, bullet)
end

function _update()
    event_class.check()
    foreach(bullets, function(bullet) bullet.y += bullet.speed.y end)

   if btn(⬅️) and player.x > 8 then player.x -= 2
   elseif btn(➡️) and player.x + player.width < 120 then player.x += 2 end
end

function draw(body)
    spr(body.sprite, body.x, body.y, body.width / 8, body.height / 8)
end

function _draw()
    map(0, 0)
    for bullet in all(bullets) do
        if bullet.y <= 0 then bullet = nil
        else draw(bullet) end
    end
    draw(player)
end
