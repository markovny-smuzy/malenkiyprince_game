///Спавнит росток баобаба внутри круга oWall
function spawn_baobab() {
    var wall = instance_find(oWall, 0);
    if (!instance_exists(wall)) {
        show_debug_message("Нет oWall, спавн невозможен");
        return;
    }
    // Радиус круга 400 (если спрайт 800x800)
    var radius = 400;
    var xx, yy;
    var found = false;
    var tries = 0;
    while (!found && tries < 50) {
        var ang = random(360);
        var r = random(radius);
        xx = wall.x + lengthdir_x(r, ang);
        yy = wall.y + lengthdir_y(r, ang);
        // Дополнительно: не спавнить слишком близко к розе или игроку
        var rose = instance_nearest(xx, yy, oRose);
        var ply = instance_nearest(xx, yy, oPlayer);
        if ((!instance_exists(rose) || point_distance(xx, yy, rose.x, rose.y) > 100) &&
            (!instance_exists(ply) || point_distance(xx, yy, ply.x, ply.y) > 100)) {
            found = true;
        }
        tries++;
    }
    instance_create_layer(xx, yy, "Instances", oBaobabSprout);
}