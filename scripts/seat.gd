class_name Seat extends RefCounted

var hand := Hand.new();
var zone: HandZone;

func _init(handZone: HandZone) -> void:
	zone = handZone;

func clear() -> void:
	hand.clear();
	zone.clear();
