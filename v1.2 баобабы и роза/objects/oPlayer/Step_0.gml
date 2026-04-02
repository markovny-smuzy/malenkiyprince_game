/// Обработка ввода и движение

// Получаем состояние клавиш
var left = keyboard_check(vk_left) or (keyboard_check_pressed(ord("A")));
var right = keyboard_check(vk_right) or (keyboard_check_pressed(ord("D")));
var up = keyboard_check(vk_up) or (keyboard_check_pressed(ord("W")));
var down = keyboard_check(vk_down) or (keyboard_check_pressed(ord("S")));

// Бег (удержание Shift)
var run = keyboard_check(vk_shift);
var current_spd = spd * (run ? run_multiplier : 1);

// Сброс флага движения
moving = false;

// Движение по горизонтали
if (left) && (!right) {
    dir = 3;              // Влево
    moving = true;
    // Пытаемся сдвинуться влево, проверяя столкновение
    if (!place_meeting(x - current_spd, y, oWall)) {
        x -= current_spd;
    }
} else if (right) && (!left) {
    dir = 1;              // Вправо
    moving = true;
    if (!place_meeting(x + current_spd, y, oWall)) {
        x += current_spd;
    }
}

// Движение по вертикали
if (up) && (!down) {
    dir = 0;              // Вверх
    moving = true;
    if (!place_meeting(x, y - current_spd, oWall)) {
        y -= current_spd;
    }
} else if (down) && (!up) {
    dir = 2;              // Вниз
    moving = true;
    if (!place_meeting(x, y + current_spd, oWall)) {
        y += current_spd;
    }
}

// Смена спрайта в зависимости от направления
switch (dir) {
    case 0: sprite_index = spr_up; break;
    case 1: sprite_index = spr_right; break;
    case 2: sprite_index = spr_down; break;
    case 3: sprite_index = spr_left; break;
}

// Управление анимацией: проигрываем, если двигаемся, иначе стоп-кадр
if (moving) {
    image_speed = 0.2;    // Можно регулировать
} else {
    image_speed = 0;
    image_index = 0;      // Стоим лицом к игроку (первый кадр)
}

if (is_watering) {
    watering_timer -= 1 / game_get_speed(gamespeed_fps);
    if (watering_timer <= 0) {
        is_watering = false;
        sprite_index = normal_sprite;
    }
}