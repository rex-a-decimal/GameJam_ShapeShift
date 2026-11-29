function applyCollisions(){

// X collisions
if (place_meeting(x + xSpd, y, oSolid)) {
    var _pixelCheck = sign(xSpd);
    while (!place_meeting(x + _pixelCheck, y, oSolid)) {
        x += _pixelCheck;
    }
    xSpd = 0;
}
x += xSpd;

//Y collisions
if (place_meeting(x, y + ySpd, oSolid)) {
    var _pixelCheckY = sign(ySpd);
    while (!place_meeting(x, y + _pixelCheckY, oSolid)) {
        y += _pixelCheckY;
    }
    ySpd = 0;
}
y += ySpd;
}