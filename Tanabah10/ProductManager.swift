import Foundation
import Combine

class ProductManager: ObservableObject {
    @Published var savedProducts: [Product] = []
    private let userDefaults = UserDefaults.standard
    private let savedProductsKey = "SavedProducts"
    
    init() {
        loadProducts()
    }
    
    func saveProduct(_ product: Product) {
        savedProducts.append(product)
        saveToUserDefaults()
    }
    
    func removeProduct(_ product: Product) {
        savedProducts.removeAll { $0.id == product.id }
        saveToUserDefaults()
    }
    
    private func loadProducts() {
        if let data = userDefaults.data(forKey: savedProductsKey),
           let products = try? JSONDecoder().decode([Product].self, from: data) {
            savedProducts = products
        }
    }
    
    private func saveToUserDefaults() {
        if let encoded = try? JSONEncoder().encode(savedProducts) {
            userDefaults.set(encoded, forKey: savedProductsKey)
        }
    }
} 