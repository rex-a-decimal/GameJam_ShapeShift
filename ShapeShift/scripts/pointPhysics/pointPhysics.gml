function pointPhysics() {
//Get x speed (player moving horizontally)
moveDir = rightKey - leftKey;
xSpd = moveDir * moveSpd;

// Checks if player is on the ground
if (place_meeting(x, y + 1, oCollisionParent) && ySpd >= 0) {
    onGround = true;
    jumpCount = 0;
} else {
    onGround = false;
    if (jumpCount == 0) { jumpCount = 1; }
}

// Gravity
ySpd += grav;
if (ySpd > termVel) { ySpd = termVel; }

// Jump (Double Jump Logic)
if (jumpKeyBuffered && jumpCount < jumpMax) {
    jumpKeyBuffered = false;
    jumpKeyBufferTimer = 0;
    jumpCount++;
    ySpd = jSpd;
}
}