var moving = false;

if (gravity_on) {
    vspeed += 0.5;
    y += vspeed;

    // Floor height per room
    var floor_height = 320; // default
    
    if (room == asset_get_index("rm_DormRoom"))  { floor_height = 300; }
    if (room == asset_get_index("rm_Closet"))    { floor_height = 300; }
    if (room == asset_get_index("rm_Cafe"))      { floor_height = 372; }
    if (room == asset_get_index("rm_Library"))   { floor_height = 372; }
    if (room == asset_get_index("rm_Park"))      { floor_height = 372; }
    if (room == asset_get_index("rm_Uni"))       { floor_height = 372; }
    if (room == asset_get_index("rm_Class"))     { floor_height = 372; }

    if (y >= floor_height) {
        y = floor_height;
        vspeed = 0;
    }
}


// --- SITTING ---
var on_ground = (y >= 320);

if (keyboard_check_pressed(vk_down) && on_ground && global.chair_available) {
    global.is_sitting = !global.is_sitting;
}

// Stand up the moment any arrow key is pressed
if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(vk_right)) {
    global.is_sitting = false;
}

// --- POSE SWITCHING ---
var o = global.outfit;
var sit_sprites   = [sprSitting,  sprSitting1,  sprSitting2,  sprSitting3,  sprSitting4];
var stand_sprites = [sprStanding, sprStanding1, sprStanding2, sprStanding3, sprStanding4];
var walkA_sprites = [sprWalkingA, sprWalkingA1, sprWalkingA2, sprWalkingA3, sprWalkingA4];
var walkB_sprites = [sprWalkingB, sprWalkingB1, sprWalkingB2, sprWalkingB3, sprWalkingB4];

if (global.is_sitting) {
    sprite_index = sit_sprites[o];
} else if (moving) {
    walk_timer++;
    if (walk_timer >= 10) {
        walk_timer = 0;
        walk_frame = (walk_frame == 1) ? 2 : 1;
    }
    sprite_index = (walk_frame == 1) ? walkA_sprites[o] : walkB_sprites[o];
} else {
    sprite_index = stand_sprites[o];
    walk_timer = 0;
    walk_frame = 1;
    global.is_sitting = false;
}

// --- DORM → CLOSET TRANSITION ---
if (room == DormRoom && x >= room_width - 10) {
    room_goto(Closet);

}
// --- HORIZONTAL MOVEMENT ---

var moving = false;

if (!global.textbox_active) {
    // --- HORIZONTAL MOVEMENT ---
    if (keyboard_check(vk_left)) {
        x -= 3;
        image_xscale = -1;
        moving = true;
        gravity_on = true;
    }
    if (keyboard_check(vk_right)) {
        x += 3;
        image_xscale = 1;
        moving = true;
        gravity_on = true;
    }

    // --- SITTING ---
    var on_ground = (y >= 320);
    if (keyboard_check_pressed(vk_down) && on_ground && global.chair_available) {
        global.is_sitting = !global.is_sitting;
    }
    if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(vk_right)) {
        global.is_sitting = false;
    }
}
if (keyboard_check(vk_left)) {
    x -= 3;
    image_xscale = -1;
    moving = true;
    gravity_on = true;
}
if (keyboard_check(vk_right)) {
    x += 3;
    image_xscale = 1;
    moving = true;
    gravity_on = true;
}

if (global.is_sitting) {
    sprite_index = sit_sprites[o];
} else if (moving) {
    walk_timer++;
    if (walk_timer >= 10) {
        walk_timer = 0;
        walk_frame = (walk_frame == 1) ? 2 : 1;
    }
    sprite_index = (walk_frame == 1) ? walkA_sprites[o] : walkB_sprites[o];
} else {
    sprite_index = stand_sprites[o];
    walk_timer = 0;
    walk_frame = 1;
}

// --- CLOSET → DORM TRANSITION ---
if (room == asset_get_index("Closet") && x <= 10) {
    room_goto(asset_get_index("DormRoom"));
}
// --- UNI → CLASS TRANSITION ---
//if (room == asset_get_index("Uni") && x >= 10) {
//    room_goto(asset_get_index("Class"));
//}

// --- CLASS → UNI TRANSITION ---
if (room == asset_get_index("Class") && x <= 10) {
    room_goto(asset_get_index("Uni"));
}
// --- UNI → CLASS TRANSITION ---
if (room == asset_get_index("Uni") && x >= 650) {
    global.textbox_message = "Press 'C' to enter Class!";
    global.textbox_active = true;
}