// 1. Calculate speed based on which direction we are moving
var _xSpd = 0;
var _ySpd = 0;

if (moveHorizontal) { _xSpd = moveSpd * dir; }
if (moveVertical)   { _ySpd = moveSpd * dir; }

// --- NEW WALL COLLISION CHECK ---
// If our next step hits a wall, flip the direction immediately!
if (place_meeting(x + _xSpd, y + _ySpd, oSolid)) {
    dir *= -1;
    // Recalculate speed with the new direction so we don't move into the wall this frame
    if (moveHorizontal) { _xSpd = moveSpd * dir; }
    if (moveVertical)   { _ySpd = moveSpd * dir; }
}

// 2. Move the platform
x += _xSpd;
y += _ySpd;

// 3. Check if we've traveled far enough to turn around
if (abs(x - startX) >= moveDistance || abs(y - startY) >= moveDistance) {
    dir *= -1; // Flip direction

}

// 4. CARRY THE PLAYER
var _player = instance_place(x, y - 2, oPlayer); // Check just above the platform
if (instance_exists(_player)) {
    if (_player.ySpd >= 0) { // If player isn't jumping
        _player.x += _xSpd;
        _player.y += _ySpd;
    }
}