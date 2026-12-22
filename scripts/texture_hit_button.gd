extends TextureButton

signal addCardToStack(card: Dictionary);

@export var textButton:Label;

@export var offsetButtonHover:Vector2 = Vector2(0, -1);
@export var offsetButtonPressed:Vector2 = Vector2(0, -4);

var startPos:Vector2;
var mouseHover:bool;

func _ready() -> void:
		await get_tree().process_frame;
		
		startPos = textButton.position;
		
		mouse_entered.connect(_on_mouse_enter);
		mouse_exited.connect(_on_mouse_exit);
		button_down.connect(_on_mouse_down);
		button_up.connect(_on_mouse_up);
		pressed.connect(_on_mouse_pressed);

func _on_mouse_enter() -> void:
	mouseHover = true;
	if not button_pressed:
		textButton.position = startPos - offsetButtonHover;

func _on_mouse_exit() -> void:
	mouseHover = false;
	if not button_pressed:
		textButton.position = startPos;

func _on_mouse_down() -> void:
		textButton.position = startPos - offsetButtonPressed;

func _on_mouse_up() -> void:
	if mouseHover:
		textButton.position = startPos - offsetButtonHover;
	else:
		textButton.position = startPos;
		
func _on_mouse_pressed() -> void:
	var cardData: Dictionary = {
		"suit": GlobalTypes.Suit.DIAMONDS,
		"rank": GlobalTypes.Rank.THREE
	}
	
	addCardToStack.emit(cardData);
