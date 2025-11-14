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
                ZStack{
                    ScrollView(.vertical){
                        LazyVStack(spacing: 10) {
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
                                        .frame(maxWidth: 4000)
                                    
                                }
                                
                                Text("\(car.make) \(car.name) \(String(car.year))")
                                    .font(.system(size: 20))
                                
                                Text("\(currencyFormat(value: car.price)) MXN")
                                    .frame(maxWidth: .infinity)
                                    .font(.system(size: 20))
                                
                                CarDeatilRow(car: car, label: "Kilometraje:", property: "mileage")
                                CarDeatilRow(car: car, label: "Tipo de motor:", property: "engineType")
                                CarDeatilRow(car: car, label: "Garantia:", property: "warranty")
                                
                                Spacer()
                                
                                CountryPicker()
                                
                                Spacer()
                            }
                            .background(.black)
                            .foregroundColor(.white)
                            .padding(.vertical, 30)
                        }
                    }
                    
                    
                    VStack{
                        Spacer()
                            .frame(maxHeight: .infinity)
                        
                        NavigationLink(destination: DealersMap()){
                            Text("Ver sucursales")
                                .font(.title)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity, maxHeight: 50)
                                .background(.black)
                                .padding(.vertical, 0)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.black)
        }
        
        
    }
}

struct CountryPicker: View {
    @State private var search: String = ""
    @State private var isAlpha: Bool = true
    @State private var result: ApiNetwork.CountryLayer? = nil
    @State private var results: [ApiNetwork.CountryLayer] = []
    @State var isLoading: Bool = false
    
    var body: some View {
        VStack{
            HStack{
                Text("Name/Alpha")
                    .bold()
                Toggle("", isOn: $isAlpha)
            }.padding(20)
            
            HStack{
                TextField("", text: $search)
                    .autocorrectionDisabled(true)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                
                
                Button(
                    action: {
                        isLoading = true
                        
                        Task{
                            do{
                                if isAlpha{
                                    result = try await ApiNetwork().getCountryByAlpha(alpha: search)
                                }else{
                                    results = try await ApiNetwork().getCountryByName(name: search)
                                }
                            }catch let error{
                                print(error)
                                print("Error searching...")
                                result = nil
                            }
                            
                            isLoading = false
                        }
                    },
                    label: {
                        Text( isLoading ? "Loading..." : "Search")
                    }
                )
                .padding(.horizontal, 20)
                .padding()
                .foregroundColor(.white)
                .bold()
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(Color.white, lineWidth: 2)
                )
                
                Spacer()
            }
            
            if isAlpha{
                if result == nil{
                    Text("No result found.")
                        .padding()
                }else {
                    let res: String = "\(result!.name) - \(result!.capital) - \(result!.region)"
                    Text("API Result: \(res)")
                        .padding()
                }
            }else {
                if results.count > 0{
                    ForEach(results, id: \.name){ result in
                        let res: String = "\(result.name) - \(result.capital) - \(result.region)"
                        Text("API Result: \(res)")
                            .padding()
                    }
                }else {
                    Text("No result found.")
                        .padding()
                }
            }
            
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
                .font(.system(size: 20))
                .bold()
                .padding(.vertical, 5)
                .frame(maxWidth: .infinity ,alignment: .init(horizontal: .leading, vertical: .center))
                .padding(.horizontal, 10)
            
            Text( getValue(forKey: property) )
                .font(.system(size: 20))
                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .center))
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    CarDetail(car: Car(id: UUID(), make: "Toyota", name: "Corolla", year: 2015, price: 210000, mileage: 85000, engineType: "Gasolina", warranty: "3 años o 60,000 km", image: "corola_2015"))
}
