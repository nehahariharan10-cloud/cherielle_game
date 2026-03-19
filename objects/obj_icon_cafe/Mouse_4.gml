if (global.room_unlocked[unlock_index]) {
    global.current_room = destination;
    room_goto(destination);
} else {
    // Optional: show why it's locked
    var time_names = ["Morning", "Evening", "Night"];
    show_message("This location isn't available at " + time_names[global.time_of_day] + ".");
}