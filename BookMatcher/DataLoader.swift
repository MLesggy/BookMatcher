//
//  DataLoad.swift
//  BookMatcher
//
//  Created by Apprenant145 on 22/10/2025.
//

import Foundation

class DataLoader {
    static func loadBookBoyfriends() -> [BookBoyfriend] {
        guard let url = Bundle.main.url(forResource: "bookBoyfriends", withExtension: "json") else {
            print("❌ Fichier JSON non trouvé")
            return []
        }
        print("📁 Fichier JSON trouvé à l’URL : \(url)")
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let bookBoyfriends = try decoder.decode([BookBoyfriend].self, from: data)
            return bookBoyfriends
        } catch {
            print("❌ Erreur de décodage JSON : \(error)")
            return []
        }
    }
}
