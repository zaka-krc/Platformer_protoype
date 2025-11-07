// dit script bevat al onze dialogen en de functie om ze te starten

// 1. globale dialoog arrays
global.welcome_dialogue = [
    { name: "gids", text: "goed gedaan! je hebt het einde bereikt." },
    { name: "gids", text: "op naar het volgende level!" }
];

// 2. functie om de dialoogbox te maken
//    we voegen '_npc_id' toe zodat de dialoogbox weet wie hem aanriep
function create_dialogue(_message_array, _npc_id) {
    
    // als er al een dialoog bezig is, start geen nieuwe
    if (instance_exists(oDialogue)) {
        return;
    }
    
    // maak het dialoog-object aan
    var _dialogue_box = instance_create_layer(x, y, "instances", oDialogue);
    
    // geef de berichten (de array) door aan het nieuwe object
    _dialogue_box.messages = _message_array;
    
    // geef de id van de npc door
    _dialogue_box.npc_caller_id = _npc_id;
    
    // start de dialoog op de eerste pagina
    _dialogue_box.current_message = 0;
}