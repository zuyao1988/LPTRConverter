//
//  UserDefaultsManager.swift
//  LOTRConverter17
//
//  Created by tyaolee on 25/8/2025.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let defaults = UserDefaults.standard
    private let key = "conversionState"
    
    func saveState(_ state: ConversionState) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(state) {
            defaults.set(data, forKey: key)
        }
    }
    
    func loadState() -> ConversionState? {
        guard let data = defaults.data(forKey: key) else { return nil }
        let decoder = JSONDecoder()
        return try? decoder.decode(ConversionState.self, from: data)
    }

    func clearState() {
        defaults.removeObject(forKey: key)
    }
}
