// Carry over outfit from previous room
sprite_index = sprSitting; // default, will be overridden below

var stand_sprites = [sprStanding, sprStanding1, sprStanding2, sprStanding3, sprStanding4];

if (room == asset_get_index("DormRoom")) {
    x = 224;
    y = 128;
    sprite_index = sprSitting;
    global.is_sitting = true;
} else {
    x = 50;
    y = 300;
    sprite_index = stand_sprites[global.outfit];
    global.is_sitting = false;
}

gravity_on = false;
vspeed = 0;
walk_frame = 1;
walk_timer = 0;

gravity_on = false;

sprite_index = sprSitting;
global.is_sitting = true;    // starts sitting on the bed
global.chair_available = false; // no chair by default
global.outfit = 0;
global.is_sitting = true;
global.chair_available = false;
