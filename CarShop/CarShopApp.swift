//
//  CarShopApp.swift
//  CarShop
//
//  Created by Francisco Alcalá on 11/11/25.
//

import SwiftUI
import SwiftData

@main
struct CarShopApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Car.self,
            Dealer.self
        ])
        
        // Creamos la configuración del modelo indicando que NO es solo en memoria
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            if try container.mainContext.fetch(FetchDescriptor<Car>()).isEmpty{
                Car.defaultCars.forEach { car in
                    container.mainContext.insert(car)
                }
            }
            
            if try container.mainContext.fetch(FetchDescriptor<Dealer>()).isEmpty{
                Dealer.defaultDealers.forEach { dealer in
                    container.mainContext.insert(dealer)
                }
            }
            
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
