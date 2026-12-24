class_name GridButtonControl extends Control

signal hitRequested;
signal passRequested;

@onready var hitButton: TextureButton = $CenterContainer/GridContainer/HitButton/TextureHitButton;
@onready var passButton: TextureButton = $CenterContainer/GridContainer/PassButton/TexturePassButton;

func _ready() -> void:
	hitButton.pressed.connect(hitRequested.emit);
	passButton.pressed.connect(passRequested.emit);
	setEnabled(false);
	
func setEnabled(enabled: bool) -> void:
	hitButton.disabled = not enabled;
	passButton.disabled = not enabled;
	modulate.a = 1.0 if enabled else 0.5;
