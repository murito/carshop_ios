//
//  DealersMap.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import SwiftUI
import MapKit
import SwiftData

struct DealersMap: View {
    @Environment(\.modelContext) private var modelContext
    @Query() private var dealers: [Dealer]
    
    // TODO: remove this line is just for testing on preview
    //let dummyDealers: [Dealer] = Dealer.defaultDealers
    
    @State var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: 20.6613833, longitude: -103.3928058
            ),
            span: MKCoordinateSpan(latitudeDelta: 0.099, longitudeDelta: 0.099)
        )
    )
    
    @State var showSheet: Bool = false
    
    let sheetHeight = stride(from: 0.6, through: 0.6, by: 0.1).map{ PresentationDetent.fraction($0) }
    
    var body: some View {
        ZStack{
            Map(position: $position){
                ForEach(dealers, id: \.self){ dealer in
                    Annotation(dealer.name, coordinate: CLLocationCoordinate2D(latitude: dealer.latitude, longitude: dealer.longitude), content: {
                        HStack{
                            Image(systemName: "mappin")
                                .font(.system(size: 30))
                                .bold()
                            
                            Text(dealer.name)
                                .padding()
                                .bold()
                                .frame(width: 200, height: 50)
                                .background(Color.black)
                                .foregroundColor(.white)
                                .border(Color.white, width: 3)
                                .padding()
                                
                        }
                    })
                }
            }
            .overlay(content: {
                VStack {
                    HStack{
                        Button("Ver Sucursales"){
                            showSheet = true
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.white)
                        .cornerRadius(16)
                        .padding(16)
                        
                        Button(action: {}){
                            NavigationStack{
                                NavigationLink(destination: ContentView()){
                                    Image(systemName: "house.fill")
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(.white)
                                        .cornerRadius(16)
                                        .padding(16)
                                }
                            }
                            .frame(width: 90, height: 30)
                            .cornerRadius(100)
                        }
                    }
                    
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .init(horizontal: .center, vertical: .top))
            })
        }.sheet(isPresented: $showSheet, content: {
            List{
                Section(header: Text("Sucursales").padding()){
                    ForEach(dealers){dealer in
                        HStack{
                            Text(dealer.name)
                                .padding()
                                .onTapGesture {apGesture in
                                    position = MapCameraPosition.region(
                                        MKCoordinateRegion(
                                            center: CLLocationCoordinate2D(
                                                latitude: dealer.latitude, longitude: dealer.longitude
                                            ),
                                            span: MKCoordinateSpan(latitudeDelta: 0.029, longitudeDelta: 0.029)
                                        )
                                    )
                                    showSheet = false
                                }
                            
                            Spacer()
                            
                            Image(systemName: "mappin")
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .cornerRadius(16)
                                .padding(16)
                        }
                        
                    }
                }
                
            }
            .presentationDetents(Set(sheetHeight))
        })
    }
}

#Preview {
    DealersMap()
        .modelContainer(for: Dealer.self, inMemory: true)
}
