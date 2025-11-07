// teken de npc-sprite zelf
draw_self();

// als de speler kan praten, teken het praat-icoontje
if (can_talk)
{

    draw_sprite(sTalkIcon, 0, x, y - 16); 
}