import gleam/io
import gleam/string
import input
import storage
import types.{type Deck}


pub fn main() {
  io.println("Welcome to StudyCard!")
  io.println("─────────────────────────────")
  let decks = storage.load()
  menu_loop(decks)
}

fn menu_loop(decks: List(Deck)) -> Nil {
  io.println("")
  io.println("What would you like to do?")
  io.println("  [1] View decks")
  io.println("  [2] Create a deck")
  io.println("  [3] Add cards to a deck")
  io.println("  [4] Study a deck")
  io.println("  [5] View struggling cards")
  io.println("  [6] Quit")
  io.print("> ")

  let input = get_input()

  case input {
    "1" -> {
      view_decks(decks)
      menu_loop(decks)
    }
    "2" -> {
      let updated_decks = create_deck(decks)
      menu_loop(updated_decks)
    }
    "6" -> io.println("Goodbye!")
    _ -> {
      io.println("Invalid option, try again")
      menu_loop(decks)
    }
  }
}

fn get_input() -> String {
  input.get_line()
}

fn view_decks(decks: List(Deck)) -> Nil {
  io.println("Your decks:")
  io.println("  (coming soon)")
}

fn create_deck(decks: List(Deck)) -> List(Deck) {
  io.println("(coming soon)")
  decks
}