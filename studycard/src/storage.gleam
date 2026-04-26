import gleam/list
import gleam/int
import gleam/string
import gleam/result
import simplifile
import types.{type Card, type Deck, Card, Deck}

const save_file = "flashcards.txt"


fn encode_card(card: Card) -> String {
  "CARD:" <> card.front <> "|" <> card.back <> "|" <> int.to_string(card.score)
}

fn encode_deck(deck: Deck) -> String {
  let card_lines = list.map(deck.cards, encode_card)
  string.join(["DECK:" <> deck.name, ..card_lines], "\n")
}

pub fn save(decks: List(Deck)) -> Result(Nil, String) {
  let contents = string.join(list.map(decks, encode_deck), "\n")
  simplifile.write(save_file, contents)
  |> result.map_error(fn(_) { "Could not write to file" })
}


fn parse_card(line: String) -> Result(Card, Nil) {
  case string.split(line, "|") {
    [front, back, score_str] ->
      case int.parse(score_str) {
        Ok(score) -> Ok(Card(front: front, back: back, score: score))
        Error(_) -> Error(Nil)
      }
    _ -> Error(Nil)
  }
}

fn parse_lines(lines: List(String), decks: List(Deck)) -> List(Deck) {
  case lines {
    [] -> list.reverse(decks)

    [line, ..rest] ->
      case string.starts_with(line, "DECK:") {
        True -> {
          let name = string.drop_start(line, 5)
          parse_lines(rest, [Deck(name: name, cards: []), ..decks])
        }
        False ->
          case string.starts_with(line, "CARD:") {
            True -> {
              let card_str = string.drop_start(line, 5)
              case decks {
                [] -> parse_lines(rest, decks)
                [current_deck, ..other_decks] ->
                  case parse_card(card_str) {
                    Error(_) -> parse_lines(rest, decks)
                    Ok(card) -> {
                      let updated = Deck(
                        name: current_deck.name,
                        cards: list.append(current_deck.cards, [card]),
                      )
                      parse_lines(rest, [updated, ..other_decks])
                    }
                  }
              }
            }
            False -> parse_lines(rest, decks)
          }
      }
  }
}

pub fn load() -> List(Deck) {
  case simplifile.read(save_file) {
    Error(_) -> []
    Ok(contents) ->
      contents
      |> string.split("\n")
      |> list.filter(fn(line) { line != "" })
      |> parse_lines([])
  }
}