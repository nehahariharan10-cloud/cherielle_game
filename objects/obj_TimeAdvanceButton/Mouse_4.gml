// obj_TimeAdvanceButton — Left Released Event

if (global.time_of_day < 2) {
    global.time_of_day++;
} else {
    global.time_of_day = 0; // wraps Night back to Morning
}

obj_GameManager.update_room_locks();

//