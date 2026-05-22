# La Visión — Guía de implementación en Godot 4
## Creado por Salva Blanco · Proyecto Creación Multimedia

---

## 1. ESTRUCTURA DE ARCHIVOS

```
res://
├── scripts/
│   ├── GameManager.gd       ← Autoload singleton (registrar en Ajustes del proyecto)
│   ├── BackButton.gd        ← Componente reutilizable para el botón "◀ Menú"
│   ├── SceneIntro.gd
│   ├── SceneTeaser.gd
│   ├── SceneMenu.gd
│   ├── SceneCredits.gd
│   ├── SceneCharacter.gd
│   ├── SceneContext.gd
│   ├── SceneMansion.gd
│   ├── SceneGame.gd
│   ├── SceneFinalRoom.gd
│   ├── ScenePuzzle.gd
│   └── SceneEnding.gd
├── scenes/
│   ├── SceneIntro.tscn      ← Escena de inicio del proyecto
│   ├── SceneTeaser.tscn
│   ├── SceneMenu.tscn       ← Escena INDEPENDIENTE (sin intro)
│   ├── SceneCredits.tscn
│   ├── SceneCharacter.tscn
│   ├── SceneContext.tscn
│   ├── SceneMansion.tscn
│   ├── SceneGame.tscn
│   ├── SceneFinalRoom.tscn
│   ├── ScenePuzzle.tscn
│   └── SceneEnding.tscn
├── assets/
│   ├── images/
│   │   ├── imagen1.png  … imagen11.png
│   │   └── llave.png  (PNG de la llave animada)
│   ├── videos/
│   │   ├── video1.ogv   (teaser)
│   │   ├── video2.ogv   (personaje 360°)
│   │   └── video3.ogv   (epílogo final)
│   └── audio/
│       └── musica_fondo.ogg
```

---

## 2. PASO 1 — REGISTRAR EL AUTOLOAD

1. Godot > Proyecto > Ajustes del proyecto > Autoloads
2. Ruta: `res://scripts/GameManager.gd`
3. Nombre: `GameManager`
4. Activa la casilla "Enable"

---

## 3. PASO 2 — ESCENA PRINCIPAL DEL PROYECTO

1. Godot > Proyecto > Ajustes del proyecto > General > Run > Main Scene
2. Selecciona `res://scenes/SceneIntro.tscn`

---

## 4. PASO 3 — CREAR LAS ESCENAS .tscn

Para cada escena, crea un nuevo archivo .tscn con la jerarquía de nodos
indicada en los comentarios del script correspondiente.
Luego asigna el script .gd al nodo raíz.

### Nodos comunes a TODAS las escenas (excepto Intro, Teaser y Menu):
- Añade un **Button** al final del árbol
- Asígnale `res://scripts/BackButton.gd`
- Se colocará automáticamente en la esquina inferior izquierda

### Tamaño de ventana recomendado: 800 × 520 px
  Proyecto > Ajustes del proyecto > Display > Window > Size

---

## 5. ÁRBOL DE NODOS POR ESCENA

### SceneIntro.tscn
```
SceneIntro (Control)
  BackgroundRect (ColorRect) — color: #0a0510, full rect
  PlaceholderLabel (Label)   — centrado, multilínea
  Character (Label)          — "🕵️", font size 48, pos y=320
  TitleLabel (Label)         — "La Visión", font size 52, lado derecho
  CreditsLabel (Label)       — "Creado por Salva Blanco", lado izquierdo
  FadeRect (ColorRect)       — negro, full rect, modulate.a=0
```

### SceneTeaser.tscn
```
SceneTeaser (Control)
  BackgroundRect (ColorRect) — color: #050308
  VideoPanel (Panel)         — 560×315, centrado
	VideoStreamPlayer        — (asigna video1.ogv cuando lo tengas)
	PlaceholderVideo (Label) — visible si no hay vídeo
  SkipButton (Button)        — "Saltar intro ▶", esquina inferior derecha
```

### SceneMenu.tscn  ← ESCENA INDEPENDIENTE
```
SceneMenu (Control)
  BackgroundRect (ColorRect) — color: #070510
  TitleLabel (Label)         — "La Visión", Creepster 64px, centrado
  SubtitleLabel (Label)      — "¿Qué oculta la mansión?", pequeño
  ButtonsVBox (VBoxContainer)
	BtnCredits  (Button)
	BtnCharacter (Button)
	BtnContext   (Button)
	BtnPlay      (Button)
```
> ⚠️ Esta escena NO tiene BackButton. Es el menú raíz.

### SceneCredits.tscn
```
SceneCredits (Control)
  BackgroundRect (ColorRect)
  PlaceholderLabel (Label)   — fondo Imagen 2, semitransparente
  TitleLabel (Label)         — "Créditos"
  CreditsContainer (VBoxContainer) — el script rellena las filas
  BackButton (Button)        — script: BackButton.gd
```

### SceneCharacter.tscn
```
SceneCharacter (Control)
  BackgroundRect (ColorRect)
  TitleLabel (Label)         — "Personaje"
  HBox (HBoxContainer)
	VideoPanel (Panel) 280×200
	  VideoStreamPlayer      — (video2.ogv)
	  PlaceholderVideo (Label)
	CharInfoVBox (VBoxContainer)
	  CharEmoji (Label)      — "🕵️", font size 52
	  BubblePanel (Panel)
		BubbleLabel (Label)
  BackButton (Button)
```

### SceneContext.tscn
```
SceneContext (Control)
  BackgroundRect (ColorRect)
  PlaceholderLabel (Label)   — Imagen 3, modulate.a=0.35
  FloatingKey (Label)        — "🗝️", font size 40, pos abs top-right
  TitleLabel (Label)         — "Contexto"
  ContentPanel (Panel)
	ContentLabel (Label)     — autowrap=true
  BackButton (Button)
```

### SceneMansion.tscn
```
SceneMansion (Control)
  BackgroundRect (ColorRect) — color: #100818
  MansionPlaceholder (Panel) — 480×320, centrado
	PlaceholderLabel (Label)
  EyeButton (Button)         — "👁️‍🗨️", font size 44, centrado inferior
  HintLabel (Label)          — "Pulsa el ojo con cerradura para comenzar"
  BackButton (Button)
```

### SceneGame.tscn
```
SceneGame (Control)
  BackgroundRect (ColorRect)  — full rect
  RoomBgRect (ColorRect)      — full rect, por encima del fondo
  RoomPlaceholder (Label)     — centrado, semitransparente
  RoomLabel (Label)           — arriba centro, font size 22
  Character (Label)           — "🕵️", font size 38, pos abs
  HiddenEye (Button)          — "👁️", font size 30, pos abs, modulate.a=0.12
  CodePopup (Panel)           — 300px ancho, centrado, oculto
	PopupTitle (Label)
	CodeDisplay (Label)       — font size 36, color amarillo
	NextRoomLabel (Label)
	ContinueButton (Button)
  ControlsLabel (Label)       — abajo centro, "← → Mover | Encuentra el ojo"
  BackButton (Button)
```
> Conecta señales mouse_entered/mouse_exited de HiddenEye a SceneGame.gd

### SceneFinalRoom.tscn
```
SceneFinalRoom (Control)
  BackgroundRect (ColorRect)   — color: #080510
  PlaceholderLabel (Label)     — Imagen 11, semitransparente
  BlinkRect (ColorRect)        — blanco, full rect, modulate.a=0
  RabbitContainer (VBoxContainer) — centrado, oculto al inicio
	RabbitLabel (Label)        — "🐰", font size 60
	BubblePanel (Panel)
	  BubbleLabel (Label)
  CompleteCodeBtn (Button)     — oculto al inicio
  BackButton (Button)
```

### ScenePuzzle.tscn
```
ScenePuzzle (Control)
  BackgroundRect (ColorRect)
  PlaceholderLabel (Label)     — Imagen 11
  PuzzleTitle (Label)          — "El Cofre Final"
  ChestLabel (Label)           — "📦", font size 72
  HintLabel (Label)            — instrucciones del código
  CodeInputsHBox (HBoxContainer) — el script genera 6 LineEdit aquí
  ErrorLabel (Label)           — rojo, oculto
  OpenButton (Button)
  SolveButton (Button)         — oculto hasta código correcto
  BackButton (Button)
```

### SceneEnding.tscn
```
SceneEnding (Control)
  BackgroundRect (ColorRect)   — color: #050308
  EndingTitle (Label)          — "Fin", Creepster 44px
  VideoPanel (Panel) 420×180
	VideoStreamPlayer          — (video3.ogv)
	PlaceholderVideo (Label)
  EndingTextPanel (Panel)
	EndingLabel (Label)
  MenuButton (Button)          — "Volver al menú"
```
> No lleva BackButton (el juego ha terminado, solo volver al menú).

---

## 6. CÓDIGO FINAL DEL PUZZLE (para pruebas)

| Posición | Habitación    | Dígito            | Valor |
|----------|---------------|-------------------|-------|
| 1        | Salón         | 3º (índice 2)     | **5** |
| 2        | Cocina        | 4º (índice 3)     | **6** |
| 3        | Baño          | 2º (índice 1)     | **9** |
| 4        | Dormitorio    | 1º (índice 0)     | **4** |
| 5        | Jardín        | 4º (índice 3)     | **3** |
| 6        | Oficina       | 2º (índice 1)     | **5** |

**Código final: 5 6 9 4 3 5**

Para cambiar los códigos de habitación, edita `ROOM_CODES` en `GameManager.gd`.
`FINAL_CODE` se recalcula automáticamente.

---

## 7. AÑADIR TUS ASSETS

### Imágenes (TextureRect en lugar de ColorRect/Label placeholder):
- Cambia los ColorRect de fondo por TextureRect
- Asigna la imagen correspondiente (imagen1.png … imagen11.png)
- Borra el nodo PlaceholderLabel una vez tengas la imagen

### Vídeos:
- Convierte a formato `.ogv` (Godot soporta Theora)
- Asígnalo al nodo `VideoStreamPlayer` > propiedad `stream`
- El script detecta automáticamente si hay vídeo y oculta el placeholder

### Música de fondo:
- Añade un nodo `AudioStreamPlayer` en GameManager o en cada escena
- Activa `Autoplay` y `Bus = Music`
- Asigna tu archivo `.ogg`

### Personaje (sprite en lugar de emoji):
- Cambia el Label del personaje por un `Sprite2D` o `AnimatedSprite2D`
- Mantén la misma lógica de posicionamiento en SceneGame.gd

---

## 8. PALETA DE COLORES (del diseño HTML original)

| Uso              | Color     |
|------------------|-----------|
| Fondo principal  | #07050f   |
| Título           | #c878f0   |
| Botones          | #d0a0f0   |
| Borde botones    | #5030a0   |
| Código/oro       | #f0c030   |
| Error            | #e04040   |
| Texto secundario | #9060d0   |
