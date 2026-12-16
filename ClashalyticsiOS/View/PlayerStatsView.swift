import SwiftUI

struct PlayerStatsView: View {
    @State var playerViewModel = PlayerViewModel()
    
    var body: some View {
        Button("Display stats") {
            Task {
                do {
                    try await playerViewModel.requestPlayerStats()
                } catch {
                    print("Failed to catch player, \(error)")
                }
                
            }
        }
        
        if let player = playerViewModel.player {
            Text(player.name)
            Text(player.tag)
        }
    }
}


#Preview {
    PlayerStatsView(playerViewModel: PlayerViewModel())
}
