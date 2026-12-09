//
//  AllergyType.swift
//  Tanabah10
//
//

import Foundation

enum AllergyType: String, Codable, CaseIterable {
    case lactose = "Lactose"
    case gluten = "Gluten"
    case none = "None"
    
    var arabicName: String {
        switch self {
        case .lactose:
            return "لاكتوز"
        case .gluten:
            return "جلوتين"
        case .none:
            return "لا يوجد"
        }
    }

    var keywords: [String] {
        switch self {
        case .lactose:
            return ["lactose", "milk", "dairy", "cream", "butter", "cheese", "yogurt", "whey",
                   "زبدة", "حليب", "لبن", "جبن", "كريمة", "قشطة", "زبادي", "ألبان", "لبنة", "مشتقات الحليب"]
        case .gluten:
            return ["gluten", "wheat", "barley", "flour", "bread", "pasta", "cereal", "rye",
                   "جلوتين", "قمح", "طحين", "دقيق", "شعير", "خبز", "معكرونة", "مكرونة", "حبوب", "شوفان"]
        case .none:
            return []
        }
    }
}
