//
//  AppState.swift
//  Tanabah10
//
//

import Foundation
import Combine

class AppState: ObservableObject {
    @Published var selectedAllergy: AllergyType = .none
    @Published var favoriteProducts: Set<String> = []
    @Published var scannedHistory: [ScannedProduct] = []
    
    struct ScannedProduct: Identifiable {
        let id = UUID()
        let name: String
        let isSafe: Bool
        let date: Date
        let allergyType: AllergyType
    }
    
    func addToFavorites(_ productName: String) {
        favoriteProducts.insert(productName)
    }
    
    func removeFromFavorites(_ productName: String) {
        favoriteProducts.remove(productName)
    }
    
    func addToHistory(product: String, isSafe: Bool) {
        let scannedProduct = ScannedProduct(
            name: product,
            isSafe: isSafe,
            date: Date(),
            allergyType: selectedAllergy
        )
        scannedHistory.append(scannedProduct)
    }
    
    func clearHistory() {
        scannedHistory.removeAll()
    }
}
