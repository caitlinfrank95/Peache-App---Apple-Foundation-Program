import MapKit

struct Clinic: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let address: String
    let phone: String
    let cost: String
    let costValue: Double
    let bulkBilling: Bool
    let latitude: Double
    let longitude: Double
    let type: String
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    var costTier: String {
        if bulkBilling || costValue == 0 { return "$" }
        else if costValue <= 100 { return "$$" }
        else if costValue <= 250 { return "$$$" }
        else { return "$$$$" }
    }
}
