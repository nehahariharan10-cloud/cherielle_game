// obj_GameManager — Create Event

// Times: 0 = Morning, 1 = Evening, 2 = Night
global.time_of_day = 0;

// Room unlock map — true = accessible at current time
// Updated every time time_of_day changes
global.room_unlocked[0] = true;  // Cafe
global.room_unlocked[1] = true;  // Library
global.room_unlocked[2] = true;  // DormRoom
global.room_unlocked[3] = true;  // Park
global.room_unlocked[4] = true;  // Uni
global.room_unlocked[5] = true;  // Class
global.room_unlocked[6] = true;  // Closet

// Track current room (used by map to show player location)
global.current_room = DormRoom;

// Call this whenever time advances
function update_room_locks() {
    var t = global.time_of_day;
    // Morning (0): everything unlocked
    // Evening (1): cafe, dorm, library, uni, park
    // Night (2): dorm, park only

    global.room_unlocked[0] = (t == 0 || t == 1);           // Cafe
    global.room_unlocked[1] = (t == 0 || t == 1);           // Library
    global.room_unlocked[2] = true;                          // DormRoom always
    global.room_unlocked[3] = true;                          // Park always
    global.room_unlocked[4] = (t == 0 || t == 1);           // Uni
    global.room_unlocked[5] = (t == 0);                     // Class (morning only)
    global.room_unlocked[6] = true;       // Closet always
	
	if (t == 0) {
        global.lecture_done = false;
    }
}



global.textbox_active = false;
global.textbox_message = "";

global.lecture_done = false;      // resets each morning
global.current_lecture = 0;       // which lecture was picked (0-3)
global.lecture_stage = 0;         // tracks where in the dialogue we are

