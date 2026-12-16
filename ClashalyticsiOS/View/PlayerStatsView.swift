import SwiftUI

struct PlayerStatsView: View {
    let player: Player
    
    var body: some View {
        ZStack {
            Color("ClashBackground")
                .ignoresSafeArea()
            
            // player banner section
            VStack {
                Text("Name : \(player.name)")
                    .foregroundStyle(Color("ClashText"))
                Text("Tag : \(player.tag)")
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
            
            Spacer()
            
            // general stats
            VStack {
                
            }
            
            // battle log
            VStack {
                
            }
            
        }
    }
}


#Preview {
    PlayerStatsView(player: Player(tag: "#12345678", name: "NoNutting", trophies: 14000))
}
