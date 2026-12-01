// Shifting rainbow gradient background
var h1 = (t * 0.3) mod 255;
var h2 = (h1 + 60) mod 255;
var c1 = make_colour_hsv(h1, 140, 255);
var c2 = make_colour_hsv(h2, 180, 255);
draw_rectangle_color(0, 0, room_width, room_height, c1, c1, c2, c2, false);

// Floating shapes
for (var i = 0; i < array_length(shapes); i++)
{
    var s = shapes[i];
    var col = make_colour_hsv((s.hue + t * 0.5) mod 255, 120, 255);

    if (s.is_square)
    {
        var r = s.size * 0.7;
        draw_primitive_begin(pr_trianglefan);
        for (var k = 0; k < 4; k++)
        {
            var a = s.rot + k * 90 + 45;
            draw_vertex_color(s.x + lengthdir_x(r, a), s.y + lengthdir_y(r, a), col, 0.35);
        }
        draw_primitive_end();
    }
    else
    {
        draw_set_alpha(0.35);
        draw_circle_color(s.x, s.y, s.size * 0.5, col, col, false);
        draw_set_alpha(1);
    }
}

draw_set_valign(fa_middle);

// Bouncing rainbow title
var title = "SHAPESHIFT";
var ts = 5;
draw_set_halign(fa_left);
var tx = room_width / 2 - string_width(title) * ts / 2;
for (var i = 1; i <= string_length(title); i++)
{
    var ch = string_char_at(title, i);
    var ty = 180 + sin((t + i * 8) * 0.08) * 14;
    var lc = make_colour_hsv((i * 25 + t * 2) mod 255, 200, 255);

    draw_set_color(c_black);                               // shadow
    draw_text_transformed(tx + 3, ty + 4, ch, ts, ts, 0);
    draw_set_color(lc);                                    // letter
    draw_text_transformed(tx, ty, ch, ts, ts, 0);

    tx += string_width(ch) * ts;
}

// Buttons
draw_set_halign(fa_center);
for (var i = 0; i < array_length(menu_items); i++)
{
    var bx = room_width / 2;
    var by = 360 + i * 80;
    var sc = scales[i];
    var w  = 160 * sc;
    var h  = 28 * sc;

    if (i == selected)
    {
        draw_set_color(c_white);
        draw_roundrect_ext(bx - w, by - h, bx + w, by + h, 30, 30, false);
        draw_set_color(make_colour_hsv((t * 2) mod 255, 220, 230));
    }
    else
    {
        draw_set_alpha(0.35);
        draw_set_color(c_white);
        draw_roundrect_ext(bx - w, by - h, bx + w, by + h, 30, 30, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }

    draw_text_transformed(bx, by, menu_items[i].label, 2 * sc, 2 * sc, 0);
}

// Hint text
draw_set_color(c_white);
draw_text(room_width / 2, room_height - 40, "W / S or Arrow Keys to choose  -  Enter to select");

// Reset draw state
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);