import SwiftUI

struct Home: View {
    // temporary variable
    @State var tag: String = ""
    @State var playerViewModel = PlayerViewModel()
    @State private var showPlayerStat: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("ClashBackground")
                    .ignoresSafeArea()
                
                VStack {
                    HStack(spacing: 6) {
                        Image("ClashalyticsLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 32, height: 32)
                        
                        Text("Clashalytics")
                            .foregroundStyle(Color("ClashText"))
                            .fontWeight(.bold)
                            .font(.title)
                        
                        Spacer()
                        
                        Button("", systemImage: "person.circle.fill") {
                            print("Temp Button")
                        }
                        .buttonBorderShape(.capsule)
                        
                    }
                    .padding()
                    
                    // search bar
                    HStack(spacing: 10) {
                        TextField("", text: $tag, prompt: Text("Enter Player Tag").foregroundStyle(Color("ClashSecondary")))
                            .foregroundStyle(Color("ClashText"))
                            .textInputAutocapitalization(.characters)
                            .autocorrectionDisabled()
                        
                        Button() {
                            Task {
                                do {
                                    try await playerViewModel.requestPlayerStats(tag: tag)
                                    
                                    showPlayerStat.toggle()
                                } catch {
                                    print(error)
                                }
                            }
                        } label: {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(Color("ClashText"))
                        }
                        .padding(8)
                        .background(Color("ClashGold"))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .frame(height: 30)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                    .background(Color("ClashCard"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color("ClashSecondary").opacity(0.3), lineWidth: 1)
                    }
                    .padding(.horizontal)
                    
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            .navigationDestination(isPresented: $showPlayerStat) {
                if let player = playerViewModel.player {
                    PlayerStatsView(player: player)
                } else {
                    Text("Invalid")
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    Home()
}
