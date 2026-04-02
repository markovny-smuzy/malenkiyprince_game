var ply = instance_nearest(x, y, oPlayer);
if (instance_exists(ply) && point_distance(x, y, ply.x, ply.y) < 64) {
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(display_get_gui_width()/2, display_get_gui_height() - 50,
              "Нажми E – полить, Q – колпак");
    draw_text(display_get_gui_width()/2, display_get_gui_height() - 80,
              "Вода: " + string(floor(water_level)) + "%");
}