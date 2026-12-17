nonisolated struct Player: Hashable, Codable {
    let tag: String
    let name: String
    let trophies: Int
    let battleCount: Int
    let wins: Int
    let loses: Int
    let clan: Clan?
    let currentDeck: [Card]
    let expLevel: Int
    let kingTowerLevel: Int
}
