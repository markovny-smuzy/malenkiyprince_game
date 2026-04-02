/// Инициализация переменных
speed = 0;                // Базовая скорость (не используется напрямую, будем двигать вручную)
spd = 3;                  // Скорость перемещения (пикселей за шаг)
run_multiplier = 2;       // Множитель скорости при беге (Shift)
dir = 2;                  // Направление взгляда: 0-вверх, 1-вправо, 2-вниз, 3-влево
moving = false;           // Двигается ли персонаж сейчас

// Спрайты для анимации (замените на названия ваших спрайтов)
spr_up = sprPlayer;
spr_down = sprPlayer;
spr_left = sprPlayer;
spr_right = sprPlayer;

// Устанавливаем начальный спрайт
sprite_index = spr_down;
image_speed = 0.2;        // Скорость анимации

has_watercan = true;      // лейка у игрока есть сразу
is_watering = false;      // анимация полива активна?
watering_timer = 0;       // таймер анимации
normal_sprite = sprPlayer;        // обычный спрайт
watering_sprite = sprPlayerWatering; // спрайт с лейкой
sprite_index = normal_sprite;	