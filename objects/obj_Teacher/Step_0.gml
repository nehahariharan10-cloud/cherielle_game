// Trigger dialogue when Riya gets close
if (!talked && distance_to_object(obj_Player) < 80 && !global.lecture_done) {
    talked = true;
    global.lecture_stage = 0;
    global.textbox_active = true;
    global.textbox_message = get_lecture_line(global.current_lecture, global.lecture_stage);
}

if (global.lecture_done && distance_to_object(obj_Player) < 80) {
    global.textbox_active = true;
    global.textbox_message = "That's all for today, Riya. Go work on that assignment!";
}

// At the bottom of obj_Teacher Step Event
if (global.textbox_active && keyboard_check_pressed(vk_enter)) {
    global.lecture_stage++;
    var msg = get_lecture_line(global.current_lecture, global.lecture_stage);
    
    if (msg == "") {
        global.textbox_active = false;
        global.lecture_done = true;
    } else {
        global.textbox_message = msg;
    }
}