//
//  ContentView.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Car.image, order: .reverse) private var cars: [Car]
    
    // TODO: remove this line is just for testing on preview
    //let dummyCars: [Car] = Car.defaultCars
    
    var body: some View {
        VStack {
            NavigationStack{
                List(cars) { car in
                    ZStack{
                        NavigationLink(destination: CarDetail(car: car)){
                            EmptyView()
                        }.opacity(0)
                        CarItem(car: car)
                    }
                    .listRowBackground(Color(.black))
                }
                .listStyle(.plain)
                .toolbarBackground(.black, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbar{
                    ToolbarItem(placement: .principal) {
                        HStack{
                            Text("Car shop")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                                .bold()
                            Image(systemName: "car.side")
                                .frame(width: 30, height: 30)
                                .foregroundColor(.white)
                                .padding()
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
        
    }
}


struct CarItem: View {
    let car: Car
    
    var body: some View {
        HStack{
            ZStack{
                if car.image.isEmpty{
                    Image(systemName: "car.circle")
                        .font(.system(size: 100))
                        .frame(width: 150)
                        .foregroundColor(.white)
                    
                }else {
                    Image(car.image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150)
                        .background(.black)
                }
                
                VStack{
                    Spacer()
                    Text(String(car.year))
                        .font(.title3)
                        .foregroundColor(.white)
                        .bold()
                        .frame(maxWidth: 150)
                        .background(.black.opacity(0.6))
                }
            }
            .frame(maxWidth: .infinity)
            .background(.black)
            .cornerRadius(10)
            .padding(.horizontal, 20)
            
            VStack{
                HStack{
                    Text(car.make)
                    Text(car.name)
                }
                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
                .bold()
                
                Text(currencyFormat(value: car.price))
                    .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .top))
            }
            .foregroundColor(.white)
            .padding()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Car.self, inMemory: true)
}
