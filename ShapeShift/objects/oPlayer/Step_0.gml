// 1. Get Inputs (from generalfunctions.gml)
getControls(); 

// 2. Shapeshifting Mechanic
if (keyboard_check_pressed(vk_shift)) {
    
    if (shape_type == "point" && lines_collected >= lines_needed) {
		can_shift = true;
        shape_type = "square";
    }
	else if (shape_type == "square") {
		shape_type = "point";
	}
}

// 3. Update Sprite
if (shape_type == "point") {
    sprite_index = point; 
} 
else if (shape_type == "square") {
    sprite_index = square; 
}

if (shape_type == "point") {
	pointPhysics();	
} 
if (shape_type == "square") {
	squarePhysics();
}


applyCollisions();

if (place_meeting(x, y, oSpike)) {
    // Teleport back to the start point
    var _start = instance_find(oStart, 0);
    if (instance_exists(_start)) {
        x = _start.x;
        y = _start.y;
        xSpd = 0;
        ySpd = 0;
    }
}

if (place_meeting(x, y, oEnd))
{
	room_goto_next();
}