class_name GridButtonControl extends Control

signal hitRequested;
signal standRequested;

@onready var hitButton: TextureButton = $CenterContainer/GridContainer/HitButton/TextureHitButton;
@onready var standButton: TextureButton = $CenterContainer/GridContainer/StandButton/TextureStandButton;

func _ready() -> void:
	hitButton.pressed.connect(hitRequested.emit);
	standButton.pressed.connect(standRequested.emit);
	setEnabled(false);
	
func setEnabled(enabled: bool) -> void:
	hitButton.disabled = not enabled;
	standButton.disabled = not enabled;
	modulate.a = 1.0 if enabled else 0.5;
