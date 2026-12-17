import SwiftUI

struct PlayerStatsView: View {
    let player: Player
    
    var body: some View {
        ZStack {
            Color("ClashBackground")
                .ignoresSafeArea()
            
            // entire container
            ScrollView {
                VStack(spacing: 16) {
                    // player banner section
                    VStack(alignment: .center) {
                        Text("\(player.name)")
                            .foregroundStyle(Color("ClashText"))
                            .font(.largeTitle.bold())
                        Text("\(player.tag)")
                            .font(.caption)
                            .foregroundStyle(Color("ClashText"))
                        
                        // clan badge and name
                        HStack {
                            Text("Badge")
                                .foregroundStyle(Color("ClashText"))
                            Text("Clan Name")
                                .foregroundStyle(Color("ClashText"))
                        }
                        
                        Text("King Level")
                            .foregroundStyle(Color("ClashText"))
                        Text("\(player.trophies)")
                            .foregroundStyle(Color("ClashText"))
                        
                        Button("Save Player") {
                            
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding()
                    .background(Color("ClashCard"))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    // general stats
                    VStack {
                        
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color("ClashCard"))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    // battle log
                    VStack {
                        
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color("ClashCard"))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
    }
}


#Preview {
    // TEMPORARY
    let sampleClan = Clan(
        tag: "#ABC123",
        name: "Example Clan",
        badgeId: 2
    )
    
    let sampleCard = Card(
        id: 26000000,
        name: "Knight",
        elixirCost: 3,
        rarity: "Common",
        iconUrls: IconUrls(
            medium: "https://example.com/knight.png", evolutionMedium: "https://example.com/knight.png"
        )
    )
    
    PlayerStatsView(player: Player(
        tag: "#12345678",
        name: "NoNutting",
        trophies: 14000,
        battleCount: 5,
        wins: 3,
        loses: 2,
        clan: sampleClan,
        currentDeck: [sampleCard],
        expLevel: 85,
        kingTowerLevel: 16
    ))
}
