var _player = instance_find(oPlayer, 0); // Find the player

if (instance_exists(_player)) {
    draw_set_color(c_white);
    
    // Draw the line counter
    draw_text(32, 32, "Lines: " + string(_player.lines_collected));
    
    // Draw a message if they can shift
    if (_player.can_shift) {
        draw_set_color(c_yellow);
        draw_text(32, 64, "Change shapes using 'Shift'!");
    }
}