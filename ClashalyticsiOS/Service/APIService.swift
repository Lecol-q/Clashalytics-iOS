import Foundation

enum APIError: Error {
    case invalidResponse
}

struct APIService {
    func fetchPlayer(tag: String) async throws -> Player {
        
        let baseURL = "https://clashalytics.onrender.com/"
        let url = URL(string: baseURL + "stats?tag=" + tag)!
        
        let request = URLRequest(url: url)

        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse, (200...299).contains(response.statusCode) else {
            throw APIError.invalidResponse
        }
        
        let decodedPlayer: Player = try JSONDecoder().decode(Player.self, from: data)
        return decodedPlayer
    }
}
