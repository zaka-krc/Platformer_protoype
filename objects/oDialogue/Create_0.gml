//de array met berichten (wordt later gevuld)
messages = [];

//op welke pagina zijn we?
//(-1 = nog niet gestart)
current_message = -1; 

//variabelen voor het typewriter-effect
char_speed = 0.5;      // letters per frame
current_char = 0;
// huidige letter 
draw_message = "";     // de tekst die op het scherm komt 

input_key = vk_enter;

//gui afmetingen
gui_width = display_get_gui_width();
gui_height = display_get_gui_height();

// deze variabele slaan we op voor de level-overgang
npc_caller_id = noone;

// variabele om bij te houden of de zin klaar is
text_finished = false;

// negeer de input op de allereerste frame
input_grace_frame = true;