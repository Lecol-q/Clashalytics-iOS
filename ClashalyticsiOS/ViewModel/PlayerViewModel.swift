import Foundation
import Observation

@Observable
class PlayerViewModel {
    let apiService = APIService()
    var player: Player?
    
    func requestPlayerStats(tag: String) async throws {
        player = try await apiService.fetchPlayer(tag: tag)
        print(player!)
    }
}
