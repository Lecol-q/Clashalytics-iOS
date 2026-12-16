import SwiftUI

struct PlayerStatsView: View {
    @State var playerViewModel = PlayerViewModel()
    let tag: String = "%23U9JP0JVR"
    
    var body: some View {
        Button("Display stats") {
            Task {
                do {
                    try await playerViewModel.requestPlayerStats(tag: tag)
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
