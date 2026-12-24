class_name CardTextures extends RefCounted

const FACE_PATH := "res://assets/cards/card_pngs/card_faces/%d.png";
const BACK: Texture2D = preload("res://assets/cards/card_pngs/card_backs/card_back.png");

const SUIT_OFFSET := {
	GlobalTypes.Suit.CLUBS: 0,
	GlobalTypes.Suit.HEARTS: 13,
	GlobalTypes.Suit.SPADES: 26,
	GlobalTypes.Suit.DIAMONDS: 39
}

static var _cache: Dictionary[int, Texture2D] = {};

static func front(card: CardData) -> Texture2D:
	var index: int = SUIT_OFFSET[card.suit] + card.rank;
	if not _cache.has(index):
		_cache[index] = load(FACE_PATH % index);
	return _cache[index];
