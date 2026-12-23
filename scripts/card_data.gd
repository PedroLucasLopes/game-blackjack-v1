class_name CardData extends RefCounted

var suit: GlobalTypes.Suit;
var rank: GlobalTypes.Rank = GlobalTypes.Rank.ACE;

func _init(cardSuit: GlobalTypes.Suit, cardRank: GlobalTypes.Rank) -> void:
	suit = cardSuit
	rank = cardRank
