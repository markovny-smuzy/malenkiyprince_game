// Взаимодействие с игроком
var ply = instance_nearest(x, y, oPlayer);
if (instance_exists(ply) && point_distance(x, y, ply.x, ply.y) < 64) {
    // Клавиша R - выдернуть
    if (keyboard_check_pressed(ord("R"))) {
        instance_destroy();
        show_message("Росток вырван. Сегодня планета в безопасности.");
        // Опционально: звук вырывания
        // audio_play_sound(sndPull, 0, false);
    }
}