window_set_size(1080, 720);

controlsSetup();

//Movement
moveDir = 0;
moveSpd = 2;
xSpd = 0; 
ySpd = 0;

//Jump
grav = 0.2;
termVel = 5;//how fast can player fall?
jSpd = -4; //jumping speed -> negative, going up is -y in GameMaker
jumpMax = 2;
jumpCount = 1;
jumpHoldTimer = 0;
jumpHoldFrames = 18;
onGround = true;


//Wall
onWall = 0;
grav_wall = 0.1;
xSpd_wJump = 5;
ySpd_wJump = -4;
ySpd_max_wall = 5;
wall_jump_delay = 0;
wall_jump_delay_max = 17;

//square requirement
lines_collected = 0;
lines_needed = 4;

//circle requirement
arcs_collected = 0;
arcs_needed = 4;

//shapeshifting time
shape_type = "point";
can_shift = false;