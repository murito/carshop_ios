//
//  ApiNetwork.swift
//  CarShop
//
//  Created by Francisco Alcalá on 13/11/25.
//

import Foundation

let apiUrl: String = "https://api.countrylayer.com/v2"

enum Secrets {
    static var accessApiKey: String {
        guard let key = Bundle.main.infoDictionary?["COUNTRY_LAYER_ACCESS_KEY"] as? String else {
            fatalError("Missing API Key")
        }
        return key
    }
}

class ApiNetwork {
    struct CountryLayer: Codable {
        let name: String
        let capital: String
        let region: String
        
        init(name: String, capital: String, region: String) {
            self.name = name
            self.capital = capital
            self.region = region
        }
    }
    
    func getCountryByAlpha(alpha: String) async throws -> CountryLayer {
        let key: String = Secrets.accessApiKey
        let url = URL(string: "\(apiUrl)/alpha/\(alpha)?access_key=\(key)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let decoder = JSONDecoder()
        let country: CountryLayer = try decoder.decode(CountryLayer.self, from: data)
        
        return country
    }
    
    func getCountryByName(name: String) async throws -> [CountryLayer] {
        let key: String = Secrets.accessApiKey
        let url = URL(string: "\(apiUrl)/name/\(name)?access_key=\(key)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        let decoder = JSONDecoder()
        return try decoder.decode([CountryLayer].self, from: data)
    }
}
