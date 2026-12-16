import SwiftUI

struct Home: View {
    // temporary variable
    @State var tag: String = ""
    @State var playerViewModel = PlayerViewModel()
    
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
                            .textInputAutocapitalization(.characters)
                            .autocorrectionDisabled()
                        
                        Button() {
                            
                        } label: {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(Color("ClashSecondary"))
                        }
                    }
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
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    Home()
}
