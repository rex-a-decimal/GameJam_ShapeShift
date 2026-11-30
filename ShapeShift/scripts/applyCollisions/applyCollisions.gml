function applyCollisions(){

// X collisions
if (place_meeting(x + xSpd, y, oCollisionParent)) {
    var _pixelCheck = sign(xSpd);
    while (!place_meeting(x + _pixelCheck, y, oCollisionParent)) {
        x += _pixelCheck;
    }
    xSpd = 0;
}
x += xSpd;

//Y collisions
if (place_meeting(x, y + ySpd, oCollisionParent)) {
    var _pixelCheckY = sign(ySpd);
    while (!place_meeting(x, y + _pixelCheckY, oCollisionParent)) {
        y += _pixelCheckY;
    }
    ySpd = 0;
}
y += ySpd;
}