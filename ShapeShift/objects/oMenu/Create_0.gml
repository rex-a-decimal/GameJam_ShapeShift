menu_items = [
    { label: "Play",     action: function() { room_goto(PointRoom); } },
    { label: "Controls", action: function() { show_message("Arrow keys / WASD to move"); } },
    { label: "Quit",     action: function() { game_end(); } }
];
selected = 0;
t = 0;
scales = array_create(array_length(menu_items), 1);

// Floating background shapes
shapes = [];
repeat (25)
{
    array_push(shapes, {
        x: random(room_width),
        y: random(room_height),
        size: random_range(20, 60),
        spd: random_range(0.5, 2),
        rot: random(360),
        rot_spd: random_range(-1, 1),
        hue: random(255),
        is_square: choose(true, false)
    });
}