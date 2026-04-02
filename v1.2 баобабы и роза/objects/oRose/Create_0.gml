// Уровень воды (0..100)
water_level = 100;
max_water = 100;

// Скорость высыхания за шаг (60 FPS -> ~3% в секунду без колпака)
drying_speed_no_cap = 0.05;
drying_speed_with_cap = 0.01;

// Надет ли колпак
cap_on = false;

// Флаг показа приветственного диалога
dialogue_shown = false;

// Спрайты состояний
spr_well = sprRoseWell;
spr_dry  = sprRoseDry;
spr_wilt = sprRoseWilted;
sprite_index = spr_well;

// Анимация полива у розы (искры, капли)
watering_anim = false;
watering_anim_timer = 0;

polyv_count = 0;   // счётчик поливов (каждые 3 -> спавн баобаба)