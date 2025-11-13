//
//  CarDetail.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import SwiftUI

struct CarDetail: View {
    let car: Car
    
    var body: some View {
        NavigationStack{
            VStack{
                if( car.image.isEmpty ){
                    Image(systemName: "car.circle")
                        .font(.system(size: 200))
                        .frame(width: 150)
                        .foregroundColor(.white)
                    
                    Text("")
                        .padding(.vertical, 5)
                }else {
                    Image(car.image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 500)
                        
                }
                
                Text("\(car.make) \(car.name) \(String(car.year))")
                    .font(.title)
                
                Text("\(currencyFormat(value: car.price)) MXN")
                    .frame(maxWidth: .infinity, alignment: .init(horizontal: .center, vertical: .center))
                    .font(.largeTitle)
                
                Text("")
                    .padding(.vertical, 5)
                
                CarDeatilRow(car: car, label: "Kilometraje:", property: "mileage")
                CarDeatilRow(car: car, label: "Tipo de motor:", property: "engineType")
                CarDeatilRow(car: car, label: "Garantia:", property: "warranty")
                
                Spacer()
                
                NavigationLink(destination: DealersMap()){
                    Text("Ver sucursales")
                }
            }
            .background(.black)
            .foregroundColor(.white)
        }
    }
}

struct CarDeatilRow: View {
    let car: Car
    let label: String
    let property: String
    
    func getValue(forKey key: String) -> String {
        switch(key){
        case "mileage": return mileageFormat(mileage: car.mileage)
        case "year": return String(car.year)
        case "price": return currencyFormat(value: car.price)
        case "engineType": return car.engineType
        case "warranty": return car.warranty
        case "make": return car.make
        case "name": return car.name
        default: return ""
        }
    }
    
    var body: some View {
        HStack{
            Text(label)
                .font(.title2)
                .bold()
                .padding(.vertical, 5)
                .frame(maxWidth: .infinity ,alignment: .init(horizontal: .leading, vertical: .center))
                .padding(.horizontal, 10)
            
            Text( getValue(forKey: property) )
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .center))
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    CarDetail(car: Car(id: UUID(), make: "Toyota", name: "Corolla", year: 2015, price: 210000, mileage: 85000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "corola_2015"))
}
