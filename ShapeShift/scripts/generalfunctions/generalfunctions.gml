 function controlsSetup() 
{
	bufferTime = 10;
	
	jumpKeyBuffered = 0;
	jumpKeyBufferTimer = 0;
	
	
}

function getControls()         
{
//inputs
rightKey = keyboard_check(ord("D")) ;

leftKey = keyboard_check(ord("A"));
           
jumpKeyBuffered = keyboard_check_pressed(vk_space);

//space key buffering 
	if (jumpKeyBuffered)
	{
		jumpKeyBufferTimer = bufferTime;
	}

	if (jumpKeyBufferTimer > 0) 
		{
			jumpKeyBuffered = 1;
			jumpKeyBufferTimer--;
		} else {
			jumpKeyBuffered = 0;
	}
}