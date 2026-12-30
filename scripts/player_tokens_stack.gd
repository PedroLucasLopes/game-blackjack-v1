class_name PlayerTokensStack extends Control

const TOKEN_SIZE := Vector2(24, 24);
const STACK_OFFSET := 3.0;
const MAX_PER_STACK := 10;
const MAX_PILES := 5;
const LABEL_SIZE := 8;

var _pileValues: Array[int] = [];
var _pilePoints: Array[PackedVector2Array] = [];

@export var gap := 4.0;
@export var tokens := 300:
	set(value):
		if value == tokens:
			return;
		tokens = value;
		_refresh();

var _stacks: Dictionary[int, int] = {};

func _ready() -> void:
	resized.connect(_layout);
	_refresh();
	
func _refresh() -> void:
	_stacks = TokenCalculator.distribute(tokens);
	_layout();

func _layout() -> void:
	_pileValues.clear();
	_pilePoints.clear();
	queue_redraw();

	var pileCounts: Array[int] = [];
	for value in _stacks:
		var left := mini(_stacks[value], MAX_PER_STACK * MAX_PILES);
		while left > 0:
			_pileValues.append(value);
			pileCounts.append(mini(left, MAX_PER_STACK));
			left -= MAX_PER_STACK;

	var columns := pileCounts.size();
	if columns == 0:
		return;

	var step := TOKEN_SIZE.x + gap;
	if columns > 1:
		step = minf(step, (size.x - TOKEN_SIZE.x) / (columns - 1));

	var totalWidth := TOKEN_SIZE.x + step * (columns - 1);
	var start := Vector2((size.x - totalWidth) / 2, size.y - TOKEN_SIZE.y);

	for column in columns:
		var points := PackedVector2Array();
		for i in pileCounts[column]:
				points.append((start + Vector2(step * column, -STACK_OFFSET * i)).round());
		_pilePoints.append(points);

func _draw() -> void:
	for pile in _pileValues.size():
		var value := _pileValues[pile];
		var texture := TokenTextures.get_texture(value);
		for point in _pilePoints[pile]:
			draw_texture(texture, point);

		var isLast := pile == _pileValues.size() - 1 or _pileValues[pile + 1] != value;
		if isLast and _stacks[value] > MAX_PER_STACK * MAX_PILES:
			_drawCount(value, _pilePoints[pile]);

func _drawCount(value: int, points: PackedVector2Array) -> void:
	var top := points[points.size() - 1];
	draw_string(
		get_theme_default_font(),
		top - Vector2(0, 2),
		"x%d" % _stacks[value],
		HORIZONTAL_ALIGNMENT_CENTER,
		TOKEN_SIZE.x,
		LABEL_SIZE
	);
