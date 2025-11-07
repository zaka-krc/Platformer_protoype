// als de dialoogbox bestaat, sta dan niet toe dat de speler beweegt
if (instance_exists(oDialogue)) 
{
    hsp = 0;
    exit; 
}



// Lees de invoer van de speler
var _keyRight = keyboard_check(vk_right); // Controleert of de rechterpijl is ingedrukt
var _keyLeft = keyboard_check(vk_left); // Controleert of de linkerpijl is ingedrukt
var _keyJump = keyboard_check_pressed(vk_space); // Controleert of de spatiebalk net is ingedrukt

// Bereken de horizontale beweging
hsp = (_keyRight - _keyLeft) * hspWalk; // Bepaalt de uiteindelijke horizontale snelheid

// Pas de zwaartekracht toe
vsp = vsp + grv; // Verhoogt de verticale snelheid om vallen te simuleren

// Controleer de springlogica
if (canJump > 0 && _keyJump) // Checkt of de speler mag springen EN de springtoets indrukt
{
    vsp = vspJump; // Past de springkracht toe
    canJump = 0; // Voorkomt dubbel springen
}


if (canJump > 0)
{
    canJump--; 
}

// Horizontale Botsing met een pilaar
if (place_meeting(x + hsp, y, oPillar)) // Controleert of er een pilaar is op de volgende x-positie
{
    while (!place_meeting(x + sign(hsp), y, oPillar)) // Beweegt de speler pixel voor pixel tot hij de pilaar raakt
    {
        x += sign(hsp); // Verplaatst de speler 1 pixel in de bewegingsrichting
    }
    hsp = 0; // Stopt de horizontale beweging volledig
}

// Verticale Botsing met een pilaar
if (place_meeting(x, y + vsp, oPillar)) // Controleert of er een pilaar is op de volgende y-positie
{
    while (!place_meeting(x, y + sign(vsp), oPillar)) // Beweegt de speler pixel voor pixel tot hij de pilaar raakt
    {
        y += sign(vsp); // Verplaatst de speler 1 pixel in de bewegingsrichting
    }
    
    if (vsp > 0) { 
        canJump = 10; 
    }
    vsp = 0; // Stopt de verticale beweging volledig
}


x += hsp; 
y += vsp; 