// 1. Get Inputs (from generalfunctions.gml)
getControls(); 

// 2. Shapeshifting Mechanic
if (keyboard_check_pressed(vk_shift)) {
    
    if (shape_type == "point" && lines_collected >= lines_needed) {
        shape_type = "square";
    }
    else if (shape_type == "square") {
        shape_type = "point"; 
        
        // [FRIEND'S NOTE]: When you finish circlePhysics(), change this to:
        // if (arcs_collected >= arcs_needed) { shape_type = "circle"; }
    } 
}

// 3. Update Sprite
if (shape_type == "point") {
    sprite_index = point; 
} 
else if (shape_type == "square") {
    sprite_index = square; 
}
// [FRIEND'S NOTE]: Add `else if (shape_type == "circle") { sprite_index = circle; }` here!


// 4. Apply Physics (The heavy lifting)
// Each script calculates the xSpd and ySpd based on the shape
if (shape_type == "point") {
	pointPhysics();	
} 
if (shape_type == "square") {
	squarePhysics();
}
// [FRIEND'S NOTE]: Uncomment this when your script is ready!
// if (shape_type == "circle") {
// 	circlePhysics();
// }

// 5. Apply Collisions and Move
// This shared script takes the xSpd and ySpd calculated above 
// and physically moves the player, stopping at walls.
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