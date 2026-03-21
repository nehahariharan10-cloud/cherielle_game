// obj_Player — Room Start Event
var stand_sprites = [sprStanding, sprStanding1, sprStanding2, sprStanding3, sprStanding4];
global.is_sitting = false;

if (room == asset_get_index("DormRoom")) {
    x = 224;
    y = 128;
    sprite_index = sprSitting;
    global.is_sitting = true;
} else if (room == asset_get_index("Closet")) {
    x = 50;
    y = 280;
} else if (room == asset_get_index("Cafe")) {
    x = 50;
    y = 300;
} else if (room == asset_get_index("Library")) {
    x = 50;
    y = 300;
} else if (room == asset_get_index("Park")) {
    x = 50;
    y = 300;
} else if (room == asset_get_index("Uni")) {
    x = 50;
    y = 300;
} else if (room == asset_get_index("Class")) {
    x = 50;
    y = 300;
} else {
    x = 50;
    y = 300;
}

sprite_index = stand_sprites[global.outfit];
