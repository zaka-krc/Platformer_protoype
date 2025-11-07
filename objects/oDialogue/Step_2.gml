// als de dialoog niet gestart is, doe niets
if (current_message == -1) {
    exit;
}

// geef 1 frame "wachttijd" zodat de toets losgelaten kan worden
if (input_grace_frame)
{
    input_grace_frame = false; // wachttijd is voorbij
    exit; // sla de rest van dit event over voor deze ene frame
}

// haal de data voor de huidige pagina op
var _current_struct = messages[current_message];
var _full_text = _current_struct.text;

// typewriter-effect
if (current_char < string_length(_full_text))
{
    var _speed_multiplier = 1 + real(keyboard_check(input_key));
    current_char += char_speed * _speed_multiplier;
    
    // zorg dat we niet te ver gaan
    current_char = clamp(current_char, 0, string_length(_full_text));
    
    draw_message = string_copy(_full_text, 1, current_char);
    
    // als het typen *precies* klaar is, update de variabele
    if (current_char == string_length(_full_text))
    {
        text_finished = true;
    }
}

// volgende pagina logica
var _input = keyboard_check_pressed(input_key);

if (_input)
{
    if (current_char < string_length(_full_text))
    {
        current_char = string_length(_full_text);
        
        // --- dit is de bugfix ---
        // update de draw_message direct naar de volle tekst
        draw_message = _full_text; 
        
        // zorg dat de 'enter' prompt direct verschijnt als we doorspoelen
        text_finished = true;
    }
    else
    {
        current_message++;
        
        // was dit het laatste bericht?
        if (current_message >= array_length(messages))
        {
            // ja, vernietig de dialoogbox
            instance_destroy();
            
            // controleer of de npc die ons aanriep nog bestaat
            // en of hij een 'next_room' variabele heeft
            if (instance_exists(npc_caller_id) && variable_instance_exists(npc_caller_id, "next_room"))
            {
                 room_goto(npc_caller_id.next_room);
            }
        }
        else
        {
            // nee, reset de typewriter
            current_char = 0;
            draw_message = "";
            
            // verberg de 'enter' prompt voor de nieuwe pagina
            text_finished = false;
        }
    }
}