draw_self();
var time_names = ["Morning", "Evening", "Night"];
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, y, time_names[global.time_of_day]);