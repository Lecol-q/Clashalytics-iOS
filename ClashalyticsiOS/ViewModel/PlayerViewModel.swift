import Foundation
import Observation

@Observable
class PlayerViewModel {
    let apiService = APIService()
    var player: Player?
    
    func requestPlayerStats() async throws {
        player = try await apiService.fetchPlayer()
    }
}
