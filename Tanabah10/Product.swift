//
//  Untitled.swift
//  Tanabah10
//
//

import Foundation
import UIKit

struct Product: Identifiable, Codable {
    let id: UUID
    let name: String
    let imageData: Data?
    let allergyType: AllergyType
    let dateAdded: Date
    
    init(name: String, image: UIImage?, allergyType: AllergyType) {
        self.id = UUID()
        self.name = name
        self.imageData = image?.jpegData(compressionQuality: 0.7)
        self.allergyType = allergyType
        self.dateAdded = Date()
    }
    
    var image: UIImage? {
        guard let imageData = imageData else { return nil }
        return UIImage(data: imageData)
    }
}
