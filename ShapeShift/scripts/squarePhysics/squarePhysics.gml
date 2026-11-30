function squarePhysics(){
    
    wall_jump_delay = max(wall_jump_delay - 1, 0);

    // 2. Horizontal movement
    // We added a check here: If we just wall jumped, don't let the player press into the wall.
    if (wall_jump_delay == 0) {
        moveDir = rightKey - leftKey;
        xSpd = moveDir * moveSpd;
    }

    // 3. Check for walls
    onWall = place_meeting(x + 1, y, oCollisionParent) - place_meeting(x - 1, y, oCollisionParent);

    // 4. Gravity and Wall Slide
    // We added a check here: If we just wall jumped, don't do the wall slide!
    if (onWall != 0 && !place_meeting(x, y + 1, oCollisionParent) && moveDir == onWall && wall_jump_delay == 0) {
        xSpd = 0; 
        
        ySpd += grav; 
        if (ySpd > 1.5) { 
            ySpd = 1.5; 
        }
    } else {
        ySpd += grav; 
        if (ySpd > termVel) { ySpd = termVel; }
    }

    // 5. Normal Jump
    if (jumpKeyBuffered && place_meeting(x, y + 1, oCollisionParent)) {
        jumpKeyBuffered = false;
        jumpKeyBufferTimer = 0;
        ySpd = jSpd;
    }

    // 6. Wall Jump
    if (onWall != 0 && !place_meeting(x, y + 1, oCollisionParent) && jumpKeyBuffered) {
        jumpKeyBuffered = false;
        jumpKeyBufferTimer = 0;
        
        xSpd = -onWall * xSpd_wJump;
        ySpd = ySpd_wJump;
        
        // THE FIX: We set the timer to just 1 frame!
        // It stops the input and the wall slide for exactly 1 frame, 
        // giving the launch code enough time to push you 4 pixels away from the wall.
		wall_jump_delay = 5;
    }
}