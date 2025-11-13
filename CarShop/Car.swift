//
//  Car.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import Foundation
import SwiftData

@Model
final class Car{
    var id: UUID = UUID()
    var make: String
    var name: String
    var year: Int
    var price: Double
    var mileage: Double
    var engineType: String
    var warranty: String
    var image: String
    
    init(id: UUID, make: String, name: String, year: Int, price: Double, mileage: Double, engineType: String, warranty: String, image: String) {
        self.id = id
        self.make = make
        self.name = name
        self.year = year
        self.price = price
        self.mileage = mileage
        self.engineType = engineType
        self.warranty = warranty
        self.image = image
    }
}

extension Car{
    static var defaultCars: [Car] {
        [
            Car(id: UUID(), make: "Toyota", name: "Corolla", year: 2015, price: 210000, mileage: 85000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "corola_2015"),
            Car(id: UUID(), make: "Honda", name: "Civic", year: 2017, price: 265000, mileage: 64000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "civic_2017"),
            Car(id: UUID(), make: "Nissan", name: "Versa", year: 2020, price: 295000, mileage: 38000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: "versa_2020"),
            Car(id: UUID(), make: "Ford", name: "Focus", year: 2014, price: 185000, mileage: 97000, engineType: "Gasolina", warranty: "2 años o 50,000 km", image: "focus_2014"),
            Car(id: UUID(), make: "Chevrolet", name: "Aveo", year: 2018, price: 215000, mileage: 52000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "aveo_2018"),
            Car(id: UUID(), make: "Kia", name: "Rio", year: 2021, price: 315000, mileage: 22000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: "rio_2021"),
            Car(id: UUID(), make: "Hyundai", name: "Elantra", year: 2022, price: 385000, mileage: 15000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: "elantra_2022"),
            Car(id: UUID(), make: "Mazda", name: "3", year: 2023, price: 410000, mileage: 12000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: "mazda3_2023"),
            Car(id: UUID(), make: "Tesla", name: "Model 3", year: 2024, price: 950000, mileage: 8000, engineType: "Eléctrico", warranty: "4 años o 80,000 km", image: "model3_2024"),
            Car(id: UUID(), make: "BMW", name: "320i", year: 2019, price: 680000, mileage: 40000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "320i_2019"),
            Car(id: UUID(), make: "Audi", name: "A3", year: 2020, price: 720000, mileage: 35000, engineType: "Gasolina", warranty: "4 años o 80,000 km", image: "a3_2020"),
            Car(id: UUID(), make: "Toyota", name: "Camry", year: 2022, price: 590000, mileage: 21000, engineType: "Híbrido", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Honda", name: "CR-V", year: 2021, price: 650000, mileage: 28000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Nissan", name: "Sentra", year: 2018, price: 255000, mileage: 58000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Ford", name: "Escape", year: 2019, price: 480000, mileage: 43000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Chevrolet", name: "Tracker", year: 2021, price: 475000, mileage: 24000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Kia", name: "Sportage", year: 2020, price: 530000, mileage: 32000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Hyundai", name: "Tucson", year: 2023, price: 590000, mileage: 10000, engineType: "Híbrido", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Mazda", name: "CX-5", year: 2024, price: 610000, mileage: 8000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Tesla", name: "Model Y", year: 2023, price: 1100000, mileage: 6000, engineType: "Eléctrico", warranty: "4 años o 80,000 km", image: ""),
            Car(id: UUID(), make: "BMW", name: "X1", year: 2022, price: 890000, mileage: 12000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Audi", name: "Q3", year: 2021, price: 870000, mileage: 18000, engineType: "Gasolina", warranty: "4 años o 80,000 km", image: ""),
            Car(id: UUID(), make: "Toyota", name: "Hilux", year: 2020, price: 520000, mileage: 45000, engineType: "Diésel", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Honda", name: "HR-V", year: 2022, price: 540000, mileage: 16000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Nissan", name: "Altima", year: 2021, price: 465000, mileage: 30000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Ford", name: "Ranger", year: 2020, price: 560000, mileage: 39000, engineType: "Diésel", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Chevrolet", name: "Onix", year: 2023, price: 365000, mileage: 8000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Kia", name: "Forte", year: 2022, price: 385000, mileage: 12000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Hyundai", name: "Accent", year: 2020, price: 315000, mileage: 27000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Mazda", name: "CX-30", year: 2021, price: 465000, mileage: 19000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Tesla", name: "Model S", year: 2020, price: 1800000, mileage: 25000, engineType: "Eléctrico", warranty: "4 años o 80,000 km", image: ""),
            Car(id: UUID(), make: "BMW", name: "i3", year: 2019, price: 720000, mileage: 30000, engineType: "Eléctrico", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Audi", name: "e-tron", year: 2021, price: 1500000, mileage: 18000, engineType: "Eléctrico", warranty: "4 años o 80,000 km", image: ""),
            Car(id: UUID(), make: "Toyota", name: "Prius", year: 2019, price: 460000, mileage: 40000, engineType: "Híbrido", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Honda", name: "Accord", year: 2020, price: 530000, mileage: 28000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Nissan", name: "Kicks", year: 2022, price: 395000, mileage: 15000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Ford", name: "Mustang", year: 2023, price: 890000, mileage: 9000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Chevrolet", name: "Camaro", year: 2021, price: 950000, mileage: 14000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Kia", name: "Soul", year: 2019, price: 345000, mileage: 47000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Hyundai", name: "Santa Fe", year: 2020, price: 520000, mileage: 31000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Mazda",name: "2", year: 2020, price: 310000, mileage: 33000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Tesla", name: "Model X", year: 2022, price: 2200000, mileage: 12000, engineType: "Eléctrico", warranty: "4 años o 80,000 km", image: ""),
            Car(id: UUID(), make: "BMW", name: "X3", year: 2023, price: 1100000, mileage: 9000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Audi", name: "A4", year: 2018, price: 580000, mileage: 50000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Toyota", name: "Yaris", year: 2021, price: 325000, mileage: 21000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: ""),
            Car(id: UUID(), make: "Honda", name: "Fit", year: 2019, price: 285000, mileage: 38000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Nissan", name: "March", year: 2018, price: 220000, mileage: 59000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Ford", name: "Explorer", year: 2020, price: 740000, mileage: 27000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Chevrolet", name: "Spark", year: 2021, price: 260000, mileage: 25000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: ""),
            Car(id: UUID(), make: "Mazda", name: "MX-5", year: 2024, price: 680000, mileage: 6000, engineType: "Gasolina", warranty: "5 años o 100,000 km", image: "")
            
        ]
        
    }
}
