draw_set_font(fntMain);
if (!global.textbox_active) exit;

var sw = display_get_gui_width();
var sh = display_get_gui_height();
var padding = 20;
var box_x1 = 40;
var box_x2 = sw - 40;
var box_y1 = sh - 110;
var box_y2 = sh - 15;

// Parchment background
draw_set_color(make_color_rgb(245, 235, 210));
draw_set_alpha(0.97);
draw_roundrect_ext(box_x1, box_y1, box_x2, box_y2, 4, 4, false);

// Outer border
draw_set_alpha(1);
draw_set_color(make_color_rgb(139, 109, 56));
draw_roundrect_ext(box_x1, box_y1, box_x2, box_y2, 4, 4, true);

// Inner border
draw_set_color(make_color_rgb(180, 150, 90));
draw_roundrect_ext(box_x1 + 4, box_y1 + 4, box_x2 - 4, box_y2 - 4, 3, 3, true);
// Message text
draw_set_alpha(1);
draw_set_color(make_color_rgb(45, 35, 20)); // deep warm brown
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fntMain); // your font here
draw_text_ext(box_x1 + padding, box_y1 + padding, global.textbox_message, -1, (box_x2 - box_x1) - (padding * 2));

// Dismiss hint — italicised feel with small text
draw_set_font(fntMain); // swap for a smaller font if you have one
draw_set_color(make_color_rgb(139, 109, 56)); // gold
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);
draw_text(box_x2 - padding, box_y2 - 8, "✦ press enter to continue");

draw_set_alpha(1);

if (global.textbox_message == "...") {
    // Soft fade to cream instead of harsh black
    draw_set_color(make_color_rgb(235, 225, 200));
    draw_set_alpha(0.95);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(80, 60, 30));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fntMain);
    draw_text(display_get_gui_width() / 2, display_get_gui_height() / 2, "~ Later that class... ~");
    draw_text(display_get_gui_width() / 2, display_get_gui_height() / 2 + 25, "✦ press enter to continue");
    exit;
}