import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        List {
            ForEach(Array(appState.favoriteProducts), id: \.self) { product in
                HStack {
                    Text(product)
                        .font(.headline)
                    Spacer()
                    Button(action: {
                        appState.removeFromFavorites(product)
                    }) {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .navigationBarTitle("المفضلة", displayMode: .large)
        .overlay(Group {
            if appState.favoriteProducts.isEmpty {
                Text("لا توجد منتجات في المفضلة")
                    .foregroundColor(.gray)
            }
        })
    }
} 