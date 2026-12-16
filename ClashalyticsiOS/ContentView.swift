import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        TabView {
            Home()
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            PlayerStatsView()
                .tabItem {
                    Label("Stats", systemImage: "house.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
