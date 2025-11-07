// als er een dialoog bezig is, doe dan niets
if (instance_exists(oDialogue) && oDialogue.current_message != -1)
{
    can_talk = false;
    exit;
}

// controleer of de speler dichtbij genoeg is
if (instance_exists(oPlayer))
{
    can_talk = (distance_to_object(oPlayer) < 50);
}
else
{
    can_talk = false;
}

// als de speler kan praten en de toets indruk
if (can_talk && keyboard_check_pressed(input_key))
{

    create_dialogue(dialogue, id);
}