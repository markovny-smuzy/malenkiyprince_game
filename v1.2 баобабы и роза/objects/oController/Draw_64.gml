// Подсказка "Подойди к Розе" (пока не подошли)
if (!global.rose_approached) {
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_text(display_get_gui_width()/2, display_get_gui_height()/2 - 100,
              "Подойди к Розе");
}

// Обучение движению (пока не начал двигаться)
if (global.movement_hint) {
    draw_set_color(c_yellow);
    draw_set_halign(fa_center);
    draw_text(display_get_gui_width()/2, display_get_gui_height()/2 + 100,
              "Используй WASD (или стрелки) для движения");
}