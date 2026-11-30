var _player = instance_find(oPlayer, 0);

if (instance_exists(_player)) {
    
    // 1. Reset text settings
    draw_set_color(c_blue);
    draw_set_halign(fa_left);
    
    // 2. Draw the Control Tutorial
    draw_text(32, 540, "CONTROLS:");
    draw_text(32, 560, "Press [A] or [D]");
	draw_text(32, 580, "to move.");
    draw_text(392, 573, "[Space] " + "\nto jump.");
    
    // 3. Draw the Line Counter (Shows current progress)
    // We use 32, 140 to leave a gap between controls and the counter
    draw_text(32, 600, "Lines: " + string(_player.lines_collected) + " / " + string(_player.lines_needed));
    
    // 4. Draw the Shift Prompt
    if (_player.lines_collected >= _player.lines_needed) {
        draw_set_color(c_yellow);
        draw_text(32, 650 , "Press [Shift] to change shape!");
        
        // Reset color to white so it doesn't bleed into other text
        draw_set_color(c_white); 
    }
}