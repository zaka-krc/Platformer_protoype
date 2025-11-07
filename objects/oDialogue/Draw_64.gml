// als de dialoog niet gestart is, teken niets
if (current_message == -1) {
    exit;
}

var _gui_width = display_get_gui_width();
var _gui_height = display_get_gui_height();

// teken de zwarte achtergrond-box
var _box_height = 100;
draw_set_alpha(0.8);
draw_set_color(c_black);
draw_rectangle(0, gui_height - _box_height, gui_width, gui_height, false);
draw_set_alpha(1.0);

// haal de naam van de spreker op
var _name = messages[current_message].name; 

// teken de naam
draw_set_font(Font1); // zorg dat je 'Font1' asset bestaat!
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(20, gui_height - _box_height + 10, _name); 

// teken de dialoog-tekst (met word-wrap)
draw_text_ext(
    20,                               // x-positie
    gui_height - _box_height + 40,    // y-positie (onder de naam)
    draw_message,                     // de "getypte" tekst
    -1,                               // regelhoogte
    gui_width - 40                    // maximale breedte 
);

// teken de "druk op enter" prompt als de tekst klaar is
if (text_finished)
{
    draw_set_halign(fa_right);  // rechts uitlijnen
    draw_set_valign(fa_bottom); // onderaan uitlijnen
    
    // laat de tekst knipperen (aan/uit op basis van de tijd)
    if (floor(get_timer() / 500000) % 2 == 0)
    {
        draw_text(gui_width - 20, gui_height - 10, "druk op [enter]");
    }

    // reset de uitlijning (goede gewoonte)
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}