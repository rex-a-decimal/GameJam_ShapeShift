function squarePhysics(){
    
    // 1. Count down the timer every frame
    wall_jump_delay = max(wall_jump_delay - 1, 0);

    // 2. Only allow player input if the timer is done
    if (wall_jump_delay == 0) {
        moveDir = rightKey - leftKey;
        xSpd = moveDir * moveSpd;
    }

    // 3. Check for walls
    onWall = place_meeting(x + 1, y, oSolid) - place_meeting(x - 1, y, oSolid);

    // 4. Gravity and Wall Slide
    if (onWall != 0 && !place_meeting(x, y + 1, oSolid) && moveDir == onWall) {
        xSpd = 0; // Stop moving horizontally so you stick
        
        ySpd += grav; 
        if (ySpd > 1.5) { 
            ySpd = 1.5; // Slide speed
        }
    } else {
        // Normal gravity
        ySpd += grav; 
        if (ySpd > termVel) { ySpd = termVel; }
    }

    // 5. Normal Jump
    if (jumpKeyBuffered && place_meeting(x, y + 1, oSolid)) {
        jumpKeyBuffered = false;
        jumpKeyBufferTimer = 0;
        ySpd = jSpd;
    }

    // 6. Wall Jump
    if (onWall != 0 && !place_meeting(x, y + 1, oSolid) && jumpKeyBuffered && wall_jump_delay == 0) {
        jumpKeyBuffered = false;
        jumpKeyBufferTimer = 0;
        
        // Push away from the wall
        xSpd = -onWall * xSpd_wJump;
        ySpd = ySpd_wJump;
        
        // THIS IS THE MAGIC LINE: Lock controls for 15 frames
        wall_jump_delay = 15; 
    }
}