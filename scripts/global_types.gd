class_name GlobalTypes extends RefCounted

enum Suit {
	HEARTS,
	DIAMONDS,
	CLUBS,
	SPADES
}

enum Rank {
	ACE = 1,
	TWO = 2,
	THREE = 3,
	FOUR = 4,
	FIVE = 5,
	SIX = 6,
	SEVEN = 7,
	EIGHT = 8,
	NINE = 9,
	TEN = 10,
	JACK = 11,
	QUEEN = 12,
	KING = 13
}

enum State {
	IDLE,
	DEALING,
	PLAYER_TURN,
	DEALER_TURN,
	ROUND_END
}

enum Result {
	PLAYER_WIN,
	DEALER_WIN,
	PUSH
}

enum Token {
	WHITE = 1,
	RED = 5,
	BLUE = 10,
	GREEN = 25,
	BLACK = 100,
	PURPLE = 500,
	YELLOW = 1000,
	ORANGE = 5000
}

const CARD_SIZE = Vector2(48, 64);
