nonisolated struct Card: Codable {
    let id: Int
    let name: String
    let elixirCost: Int?
    let rarity: String
    let iconUrls: IconUrls
}
