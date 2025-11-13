//
//  Dealer.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import Foundation
import SwiftData

@Model
final class Dealer{
    var id: UUID = UUID()
    var name: String
    var latitude: Double
    var longitude: Double
    
    init(id: UUID, name: String, latitude: Double, longitude: Double) {
        self.id = id
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
    }
}


extension Dealer{
    static var defaultDealers: [Dealer] {
        [
            Dealer(id: UUID(), name: "Grupo Plascencia", latitude: 20.6437563, longitude: -103.4117188),
            Dealer(id: UUID(), name: "Toyota Country", latitude: 20.69845, longitude: -103.3714713),
            Dealer(id: UUID(), name: "Toyota Acueducto", latitude: 20.7233263, longitude: -103.4197064),
            Dealer(id: UUID(), name: "Naosa Chevrolet", latitude: 20.6586546, longitude: -103.3889186),
            Dealer(id: UUID(), name: "Mazda Gonzalez Gallo", latitude: 20.648025, longitude: -103.3373061),
            Dealer(id: UUID(), name: "Kia Lopez Mateos", latitude: 20.642578, longitude: -103.410581)
        ]
    }
}
