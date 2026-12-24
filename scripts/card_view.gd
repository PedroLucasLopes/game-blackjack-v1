class_name CardView extends Control

signal arrived;

const FLIP_TIME := 0.2;

@onready var cardTexture: TextureRect = $CardTexture;

var data: CardData;
var faceUp := false;
var isMoving := false;

var _target := Vector2.INF;
var _moveTween: Tween;

func setup(cardData: CardData) -> void:
	data = cardData;
	
func _ready() -> void:
	cardTexture.texture = CardTextures.BACK;

func moveTo(target: Vector2, duration: float) -> void:
	if target == _target:
		return;
	_target = target;
	
	if _moveTween:
		_moveTween.kill();
	
	isMoving = true;
	_moveTween = create_tween();
	_moveTween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT);
	_moveTween.tween_property(self, "position", target, duration);
	_moveTween.tween_callback(_onArrived);

func waitArrival() -> void:
	if isMoving:
		await arrived;

func reveal() -> void:
	if faceUp:
		return;
	faceUp = true;
	
	var flipTime := FLIP_TIME / 2;
	var tween := create_tween();
	
	tween.tween_property(self, "scale:x", 0.0, flipTime);
	tween.tween_callback(func(): cardTexture.texture = CardTextures.front(data));
	tween.tween_property(self, "scale:x", 1.0, flipTime);
	await tween.finished;

func _onArrived() -> void:
	isMoving = false;
	arrived.emit();
