//
//  Order.swift
//  CupcakeCorner
//
//  Created by Vitor Grangeia on 10/08/25.
//

import Foundation

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _specialRequestEnabled = "specialRequestEnabled"
        case _extraFrosting = "extraFrosting"
        case _addSprinkles = "addSprinkles"
        case _name = "name"
        case _city = "city"
        case _streetAddress = "streetAddress"
        case _zip = "zip"
    }

    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]

    var type = 0
    var quantity = 3

    var extraFrosting = false
    var addSprinkles = false
    
    var name = ""
    var streetAddress = ""
    var city = ""
    var zip = ""

    
    var specialRequestEnabled = false {
        didSet {
            if specialRequestEnabled == false {
                extraFrosting = false
                addSprinkles = false
            }
        }
    }
    
    var hasValidAddress: Bool {
        if name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
           streetAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
           city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            zip.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return false
        }
        
        return true
    }
    
    var cost: Decimal {
        // $2 por bolo
        var cost = Decimal(quantity) * 2

        // bolos complicados custam mais
        cost += Decimal(type) / 2

        // $1/bolo para cobertura extra
        if extraFrosting {
            cost += Decimal(quantity)
        }

        // $0.50/bolo para granulados
        if addSprinkles {
            cost += Decimal(quantity) / 2
        }

        return cost
    }

}
