# Cómo colocar tus assets

## Imágenes de habitaciones → assets/images/
Nombra cada archivo exactamente así:
- salon.png
- cocina.png
- bano.png
- dormitorio.png
- jardin.png
- oficina.png
- mansion.png      (pantalla de inicio del juego)
- imagen1.png      (fondo de la intro)
- imagen2.png      (fondo de créditos)
- imagen3.png      (fondo de contexto)
- imagen11.png     (dormitorio secreto / puzzle)

## Animaciones del personaje → assets/anims/personaje.tres
Crea un recurso SpriteFrames en Godot con estas animaciones:
- idle   (personaje quieto)
- walk   (personaje andando)

Pasos en Godot:
1. Selecciona el nodo Character (AnimatedSprite2D) en SceneGame
2. En el Inspector, haz clic en "Sprite Frames" → "New SpriteFrames"
3. Abre el editor de SpriteFrames
4. Crea animaciones "idle" y "walk" y añade tus fotogramas
5. Guarda el recurso como res://assets/anims/personaje.tres
