

if (can_talk)
{

    // We gebruiken 'var' zodat ze up-to-date zijn.
    var _gui_width = display_get_gui_width();
    var _gui_height = display_get_gui_height();

    // Zorg ervoor dat je de juiste font-asset gebruikt (bijv. Font1)
    draw_set_font(Font1); 
    draw_set_color(c_white);

    // Zet de tekstuitlijning op rechtsonder
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);

    // Teken de tekst rechtsonder, met een kleine marge

    draw_text(_gui_width - 20, _gui_height - 10, "druk op [enter]");


    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white); 
    draw_set_font(-1); 
}