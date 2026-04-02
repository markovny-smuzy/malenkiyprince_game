// 1. Высыхание
var drying_speed = drying_speed_no_cap;
if (cap_on) drying_speed = drying_speed_with_cap;
water_level -= drying_speed;
water_level = clamp(water_level, 0, max_water);

// 2. Смена внешнего вида по уровню воды
if (water_level <= 0)
    sprite_index = spr_wilt;
else if (water_level < 30)
    sprite_index = spr_dry;
else
    sprite_index = spr_well;

// 3. Таймер анимации полива
if (watering_anim) {
    watering_anim_timer -= 1 / game_get_speed(gamespeed_fps);
    if (watering_anim_timer <= 0)
        watering_anim = false;
}

// 4. Взаимодействие с игроком (радиус 64 пикселя)
var ply = instance_nearest(x, y, oPlayer);
if (instance_exists(ply) && point_distance(x, y, ply.x, ply.y) < 64) {
    
    if (!dialogue_shown) {
        dialogue_shown = true;
        show_message("Привет! Я Роза. Пожалуйста, заботься обо мне.\nПоливай (E) и используй колпак (Q).");
    }
    
    if (keyboard_check_pressed(ord("E"))) {
        if (ply.has_watercan) {
            if (water_level < max_water) {
                water_level += 50;
                if (water_level > max_water) water_level = max_water;
				// Увеличиваем счётчик поливов
				polyv_count++;
				if (polyv_count >= 3) {
				polyv_count = 0;
				// Спавним росток баобаба в безопасной зоне (внутри oWall)
				spawn_baobab();
				}
                // Запуск анимации полива у игрока
				ply.is_watering = true;
				ply.watering_timer = 0.5;
				ply.sprite_index = ply.watering_sprite;
                watering_anim = true;
                watering_anim_timer = 0.5;
                // audio_play_sound(sndWater, 0, false);
            } else {
                show_message("Роза уже полита.");
            }
        } else {
            show_message("У тебя нет лейки!");
        }
    }
    
    if (keyboard_check_pressed(ord("Q"))) {
        cap_on = !cap_on;
        if (cap_on)
            show_message("Ты надел колпак. Роза будет сохнуть медленнее.");
        else
            show_message("Ты снял колпак. Роза будет сохнуть быстрее.");
    }
}