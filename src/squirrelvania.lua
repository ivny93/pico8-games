function _init()
    player = body_class.new(0, 64, 8, 8, 0)
    player.on_ground = false
    --player.speed.y = 1
    camera = body_class.new(-60, 0, 128, 128)
    world = {
        body_class.new(-31, 0, 1, 130), -- left limit
        body_class.new(300, 1, 1, 130), -- right limit
        body_class.new(-35, 110, 350, 24), -- bottom limit
        body_class.new(32, 102, 8, 8, 16),
        body_class.new(40, 102, 8, 8, 16),
        body_class.new(48, 102, 8, 8, 16),
        body_class.new(80, 90, 8, 8, 17),
        body_class.new(88, 90, 8, 8, 17),
        body_class.new(96, 90, 8, 8, 17),
        body_class.new(104, 90, 8, 8, 17),
        body_class.new(112, 90, 8, 8, 16),
        body_class.new(152, 93, 8, 8, 17),
        body_class.new(160, 93, 8, 8, 16),
        body_class.new(168, 93, 8, 8, 17),
        body_class.new(176, 93, 8, 8, 17),
    }
    x_speed_limit = boundaries_class.new(-3, 3)
end

function check_and_run_speed(body)
    function get_speed_boundaries(overlap_fn, dist_fn)
        local dist = 128
        for elem in all(world) do
            local d = dist_fn(body, elem)
            if overlap_fn(body, elem) and d >= 0 then
                dist = min(dist, d)
            end
        end
        return boundaries_class.new(-1 * dist, dist)
    end

    local x_limit = boundaries_class.new(-128, 128)
    if body.speed.x > 0 then
        x_limit = get_speed_boundaries(vertical_overlap, function (a, b) return b.x - right(a) end)
    elseif body.speed.x < 0 then
        x_limit = get_speed_boundaries(vertical_overlap, function (a, b) return a.x - right(b) end)
    end
    body.speed.x = x_limit:limit(body.speed.x)
    body.x += body.speed.x

    local y_limit = boundaries_class.new(-128, 128)
    if body.speed.y > 0 then
        y_limit = get_speed_boundaries(horizontal_overlap, function (a, b) return b.y - bottom(a) end)
    elseif body.speed.y < 0 then
        y_limit = get_speed_boundaries(horizontal_overlap, function (a, b) return a.y - bottom(b) end)
    end
    body.speed.y = y_limit:limit(body.speed.y)
    body.y += (body.speed.y > 0 and flr or ceil)(body.speed.y)
end

function on_ground(body)
    body.on_ground = false
    for elem in all(world) do
        if horizontal_overlap(body,elem) and elem.y - bottom(body) == 0 then
            body.on_ground = true
            return
        end
    end
end

function _update()
    on_ground(player)
    if player.on_ground then
        if btnp(❎) then
            player.speed.y = -4.5
        else
            if btn(➡️) then player.speed.x += 0.2
            elseif btn(⬅️) then player.speed.x -= 0.2
            elseif player.speed.x > 0 then player.speed.x -= min(1, player.speed.x)
            elseif player.speed.x < 0 then player.speed.x += min(1, abs(player.speed.x)) end
            player.speed.x = x_speed_limit:limit(player.speed.x)
        end
    else
        player.speed.y += 0.5
    end
    check_and_run_speed(player)
    camera.x += player.speed.x
    if player.speed.x ~= 0 then player.face_left = player.speed.x < 0 end
end

function draw(body)
    if not intersect(body, camera) then return end 
    spr(body.sprite, flr(body.x - camera.x), flr(body.y - camera.y), body.width / 8, body.height / 8, body.face_left)
end

function _draw()
    rectfill(0, 0, 128, 128, 1)
    rectfill(0, 110, 128, 128, 3)
    foreach(world, function(block) if block.sprite then draw(block) end end)
    draw(player)
    print("pos: "..player.x, 1, 1 ,7)
    print(" x "..player.y, 40, 1, 7)
    print("speed: "..player.speed.x, 1, 11, 7)
    print(" x "..player.speed.y, 42, 11, 7)
    print("camera:"..camera.x,1, 21, 7)
    print(" x "..camera.y, 52, 21, 7)
end