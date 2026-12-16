import Foundation

enum APIError: Error {
    case invalidResponse
}

struct APIService {
    func fetchPlayer(tag: String) async throws -> Player {
        
        var URL = URLComponents(string: "https://clashalytics.onrender.com/stats")!
        
        URL.queryItems = [URLQueryItem(name: "tag", value: tag)]
        
        let url = URL.url!
        
        let request = URLRequest(url: url)

        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let response = response as? HTTPURLResponse, (200...299).contains(response.statusCode) else {
            throw APIError.invalidResponse
        }
        
        let decodedPlayer: Player = try JSONDecoder().decode(Player.self, from: data)
        return decodedPlayer
    }
}
