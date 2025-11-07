# Case Study: 2D-Platformer (GameMaker Studio)

Dit project bevat een 2D-platformer prototype, ontwikkeld in GameMaker Studio.  
Het dient als praktische case study en demonstratie van de kernfunctionaliteiten van de engine.

---

## Features

### Basis Spelerbesturing
- Vloeiende loop- en springmechanieken met zwaartekracht.
- Gebouwd op nauwkeurige inputdetectie voor consistente gameplay.

### Pixel-Perfect Botsingen
- Aangepaste botsingslogica via `place_meeting` in het Step Event.  
- Zorgt voor pixel-perfecte interactie met platformen (`oPillar`) zonder dat de speler vastloopt.

### Gevarenzones
- Botsing met `oWall` triggert een reset via het Collision Event.  
- De speler keert automatisch terug naar het beginpunt (Room Start).

### Gedegekoppeld Dialoogsysteem
Een geavanceerd, modulair dialoogsysteem gebaseerd op de officiële GameMaker-tutorials.

Belangrijkste eigenschappen:
- Data-opslag: Dialoog wordt beheerd via globale arrays en structs (`scDialogue`), los van objectlogica.  
- Triggers: NPC’s (`oNPC`) detecteren de speler en starten de juiste dialoog.  
  - Dialoog kan eenvoudig worden toegewezen in de Room Editor via *Variable Definitions*.  
- Engine: Een apart object (`oDialogue`) verwerkt de volledige dialooglogica, inclusief het pauzeren van de speler via `instance_exists`.

### Typewriter Teksteffect
- Tekst verschijnt letter voor letter op het scherm.  
- Ondersteunt een "doorspoel"-functie bij ingedrukt houden van de interactietoets.  
- Toont een knipperende prompt ("druk op [Enter]") wanneer de zin volledig is weergegeven.

### Geavanceerde Input-verwerking
- Houdt rekening met frame-perfect inputconflicten via een `input_grace_frame`.  
- Voorkomt dat de eerste dialoogpagina per ongeluk wordt overgeslagen.

### Levelovergangen
- Na het voltooien van een dialoog met een NPC start automatisch een levelovergang (`room_goto`).

---

## Besturing

| Toets | Actie |
|-------|-------|
| Links / Rechts | Lopen |
| Spatiebalk | Springen |
| Enter | Interactie / Dialoog starten of verdergaan |

---

## Inhoud van het Project

Deze map bevat naast de GameMaker-projectbestanden ook:

- **GAME ENGINE.pdf**  
  Het volledige onderzoeksrapport over de theorie, ontwikkeling en evaluatie van de GameMaker-engine.

- **GAME.zip**  
  Een gecomprimeerd bestand met de standalone executable (.exe) van het spel, klaar om te spelen zonder GameMaker-installatie.

---

## Samenvatting

Dit prototype demonstreert hoe een degelijk opgebouwde GameMaker-engine functioneert op vlak van besturing, botsingen, dialoogsystemen en inputverwerking.  
Het vormt de basis voor verdere uitbreiding tot een volwaardige 2D-platformer.
