t += 1;

// Move shapes upward, wrap around
for (var i = 0; i < array_length(shapes); i++)
{
    var s = shapes[i];
    s.y   -= s.spd;
    s.rot += s.rot_spd;
    if (s.y < -s.size)
    {
        s.y = room_height + s.size;
        s.x = random(room_width);
    }
}

// Input
var n = array_length(menu_items);
var up   = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"));
var down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
selected = (selected + down - up + n) mod n;

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space))
{
    menu_items[selected].action();
}

// Smooth grow/shrink of buttons
for (var i = 0; i < n; i++)
{
    scales[i] = lerp(scales[i], (i == selected) ? 1.15 : 1, 0.2);
}