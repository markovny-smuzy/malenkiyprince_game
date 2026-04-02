if (global.movement_hint) {
    if (keyboard_check(ord("A")) || keyboard_check(ord("D")) ||
        keyboard_check(ord("W")) || keyboard_check(ord("S")) ||
        keyboard_check(vk_left) || keyboard_check(vk_right) ||
        keyboard_check(vk_up) || keyboard_check(vk_down)) {
        global.movement_hint = false;
    }
}