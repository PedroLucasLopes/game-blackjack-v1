extends Node2D

@onready var hitButton: Button = $Button;

func _ready() -> void:
	hitButton.pressed.connect(_on_button_pressed);

func _on_button_pressed() -> void:
	print("Clicou");
