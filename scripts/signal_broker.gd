extends Node2D

@onready var cardAmount: CardAmount = $CardAmount;
@onready var hitButton: TextureButton = $GridButtonControl/CenterContainer/GridContainer/HitButton/TextureHitButton;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hitButton.addCardToStack.connect(cardAmount.addCardToStack);
