pub type Card {
    Card( front: String, back: String, score : Int)
}
pub type Deck {
    Deck(name: String, cards: List(Card))
}