import Foundation

import Combine

class FavouritesManager: ObservableObject {
    @Published var favouriteIDs: [String] = []
    
    func isFavourited(_ clinic: Clinic) -> Bool {
        favouriteIDs.contains(clinic.name + clinic.address)
    }
    
    func toggle(_ clinic: Clinic) {
        let key = clinic.name + clinic.address
        if favouriteIDs.contains(key) {
            favouriteIDs.removeAll { $0 == key }
        } else {
            favouriteIDs.append(key)
        }
    }
}
