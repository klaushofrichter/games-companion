import SwiftUI

/// One game the table can play, as the companion advertises it.
///
/// The public games are listed here. Games that must stay out of this public
/// repository come from `Private/house-games.json` (with their pictures in the
/// same folder), which is git-ignored and bundled when it exists. Later the
/// table PC can send its own list; the bundled one stays the fallback.
struct Game: Identifiable {
    enum Source: String {
        case builtIn = "Built in"
        case extraGames = "Extra games"
        /// A game with a repository of its own (synth-game, ge150pro-game).
        case addOn = "Add-on"
        case house = "House game"
    }

    /// How the game's hero picture is made.
    enum Art {
        /// A board screenshot, `<id>.webp`.
        case screenshot
        /// Hexagonal tiles in a honeycomb (image files, repeated as needed).
        case hexTiles([String])
        /// Pictures side by side on a grid floor.
        case imageRow([String])
        /// An oval track with coloured marbles and a title.
        case marbleTrack(String)
    }

    let id: String
    let name: String
    let players: String
    let tagline: String
    let description: String
    let phone: String
    let source: Source
    let color: Color
    let art: Art
    /// A phone screenshot (file name in Games/ or Private/), shown next to what the phone does.
    var phoneImage: String? = nil
}

extension Game {
    static let publicGames: [Game] = [
        Game(id: "holdem", name: "Hold'em", players: "2–8",
             tagline: "Fixed-limit Texas Hold'em",
             description: "The board shows the shared cards and the pot. AI players in two styles, side pots and awards at the end.",
             phone: "Your two cards stay hidden on your phone.",
             source: .builtIn, color: Color(red: 0.13, green: 0.55, blue: 0.33), art: .screenshot, phoneImage: "holdem-phone"),
        Game(id: "backgammon", name: "Backgammon", players: "2",
             tagline: "The classic race for two",
             description: "Roll, move your checkers by tap or drag, hit blots and bear off first. Matches with the doubling cube; AI up to a neural-network engine.",
             phone: "Played on the board; the phone holds your seat.",
             source: .extraGames, color: Color(red: 0.62, green: 0.32, blue: 0.18), art: .screenshot),
        Game(id: "liars-dice", name: "Liar's Dice", players: "2–6",
             tagline: "Bid, bluff, call the lie",
             description: "Bid how many dice of a face are on the table, or call the last bid a lie. Lose a die when you're wrong; the last player with dice wins.",
             phone: "Your dice are rolled in secret under your phone.",
             source: .extraGames, color: Color(red: 0.75, green: 0.20, blue: 0.20), art: .screenshot, phoneImage: "liars-dice-phone"),
        Game(id: "skat", name: "Skat", players: "3–4",
             tagline: "Germany's classic card game",
             description: "Bid, take the skat, announce your game, ten tricks. French or German cards; AI in three styles, the strongest with a double-dummy solver.",
             phone: "Your cards are on your phone; fling one off the top into the trick.",
             source: .extraGames, color: Color(red: 0.32, green: 0.36, blue: 0.80), art: .screenshot, phoneImage: "skat-phone"),
        Game(id: "chess", name: "Chess", players: "2",
             tagline: "Tap a piece, tap its square",
             description: "Clocks from bullet to classical, or none. AI from 400 to 2200 Elo, or Stockfish and the Lichess cloud.",
             phone: "Played on the board; the phone holds your seat.",
             source: .extraGames, color: Color(red: 0.55, green: 0.55, blue: 0.60), art: .screenshot),
        Game(id: "mexican-train", name: "Mexican Train", players: "2–8",
             tagline: "Dominoes up to double twelve",
             description: "Grow your own train from the hub, or the Mexican train everyone shares. Animated backgrounds, its own music and sound.",
             phone: "Your tiles stay on your phone; two taps to play.",
             source: .extraGames, color: Color(red: 0.30, green: 0.45, blue: 0.85), art: .screenshot),
        Game(id: "last-card", name: "Last Card", players: "2–8",
             tagline: "Match the colour or the number",
             description: "Skips, reverses, draw cards and wilds. Shout your last card and be first to 200 points.",
             phone: "Push a card off the top of your phone onto the pile.",
             source: .extraGames, color: Color(red: 0.90, green: 0.40, blue: 0.15), art: .screenshot, phoneImage: "last-card-sling-phone"),
        Game(id: "freecell", name: "FreeCell", players: "1",
             tagline: "Solitaire on the board",
             description: "Drag the cards with a finger, or tap them. Every deal can be solved; a hint shows the way and undo takes anything back.",
             phone: "The phone joins and picks how the cards look.",
             source: .builtIn, color: Color(red: 0.10, green: 0.50, blue: 0.45), art: .screenshot),
        Game(id: "roulette", name: "Roulette", players: "1–6",
             tagline: "European single-zero roulette",
             description: "Everyone bets at once, then the wheel spins. Three AI styles. Points only, never money.",
             phone: "Place your bets from your phone.",
             source: .builtIn, color: Color(red: 0.70, green: 0.15, blue: 0.20), art: .screenshot, phoneImage: "roulette-phone"),
        Game(id: "fm1-synth", name: "FM-1 Synth", players: "1",
             tagline: "A pocket synthesizer, emulated",
             description: "Not quite a game: the M-VAVE FM-1 or the SMK-37 on the board, played by touch with as many fingers as you like.",
             phone: "Pick one of the community's firmwares on your phone.",
             source: .addOn, color: Color(red: 0.80, green: 0.45, blue: 0.38), art: .screenshot, phoneImage: "fm1-synth-phone"),
        Game(id: "pachisi", name: "Pachisi", players: "2–4",
             tagline: "Race your tokens home",
             description: "Roll a 6 to leave the start, touch a token to move it, land on someone to send them back.",
             phone: "Played on the board; the phone holds your seat.",
             source: .builtIn, color: Color(red: 0.85, green: 0.65, blue: 0.10), art: .screenshot),
        Game(id: "ge150-pro", name: "GE150 Pro", players: "1",
             tagline: "Remote control for a guitar pedal",
             description: "Not a game either: the Mooer GE150 Pro's signal chain, settings and presets on the board. Needs the pedal on the table's USB.",
             phone: "Switch sounds and run a click from your phone.",
             source: .addOn, color: Color(red: 0.78, green: 0.66, blue: 0.30), art: .screenshot, phoneImage: "ge150-pro-phone"),
        Game(id: "coin-flip", name: "Coin Flip", players: "1–8",
             tagline: "Heads or tails?",
             description: "Everyone guesses, then the coin flips. Most correct guesses wins. The quickest game at the table.",
             phone: "Guess from your phone.",
             source: .builtIn, color: Color(red: 0.75, green: 0.60, blue: 0.25), art: .screenshot, phoneImage: "coin-flip-phone"),
    ]

    /// Public and house games mixed, so the house games don't all come at the end.
    static let catalog: [Game] = {
        let house = houseGames()
        guard !house.isEmpty else { return publicGames }
        var all: [Game] = []
        let step = max(1, publicGames.count / house.count)
        var h = house.makeIterator()
        for (i, game) in publicGames.enumerated() {
            all.append(game)
            if (i + 1) % step == 0, let next = h.next() { all.append(next) }
        }
        while let next = h.next() { all.append(next) }
        return all
    }()

    /// `Private/house-games.json`, if it was bundled.
    private static func houseGames() -> [Game] {
        guard let url = Bundle.main.url(forResource: "house-games", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return [] }
        do {
            return try JSONDecoder().decode([Entry].self, from: data).map(\.game)
        } catch {
            NSLog("GameCompanion: house-games.json: %@", String(describing: error))
            return []
        }
    }

    private struct Entry: Decodable {
        struct ArtEntry: Decodable {
            let kind: String
            let images: [String]?
            let title: String?
        }
        let id, name, players, tagline, description, phone: String
        let phoneImage: String?
        let color: [Double]
        let art: ArtEntry

        var game: Game {
            let art: Art
            switch self.art.kind {
            case "hexTiles": art = .hexTiles(self.art.images ?? [])
            case "imageRow": art = .imageRow(self.art.images ?? [])
            default: art = .marbleTrack(self.art.title ?? name)
            }
            let c = color + [0, 0, 0]
            return Game(id: id, name: name, players: players, tagline: tagline, description: description, phone: phone,
                        source: .house, color: Color(red: c[0], green: c[1], blue: c[2]), art: art, phoneImage: phoneImage)
        }
    }
}

/// Images bundled from Games/ or Private/, loaded by file name (they aren't in the
/// asset catalog), "<name>.webp" unless the name has an extension. Kept once decoded:
/// the showcase asks for the same pictures every few seconds, all day.
func bundledImage(_ name: String) -> UIImage? {
    if let cached = imageCache.object(forKey: name as NSString) { return cached }
    let file = name as NSString
    let ext = file.pathExtension.isEmpty ? "webp" : file.pathExtension
    guard let url = Bundle.main.url(forResource: file.deletingPathExtension, withExtension: ext),
          let image = UIImage(contentsOfFile: url.path) else { return nil }
    imageCache.setObject(image, forKey: name as NSString)
    return image
}

private let imageCache = NSCache<NSString, UIImage>()
