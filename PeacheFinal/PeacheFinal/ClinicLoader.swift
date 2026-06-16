import Foundation

func loadClinics() -> [Clinic] {
    var all: [Clinic] = []
    all += loadScreenings()
    all += loadGPs()
    all += loadSpecialists()
    return all
}

private func loadScreenings() -> [Clinic] {
    guard let url = Bundle.main.url(forResource: "screenings", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let json = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]]
    else { return [] }
    
    return json.compactMap { dict in
        guard let name = dict["name"] as? String,
              let address = dict["address"] as? String,
              let phone = dict["phone"] as? String,
              let lat = dict["latitude"] as? Double,
              let lng = dict["longitude"] as? Double,
              let bulkBilling = dict["bulk_billing"] as? Bool,
              let cost = dict["cost"] as? Double,
              let category = dict["category"] as? String
        else { return nil }
        return Clinic(
            name: name,
            address: address,
            phone: phone,
            cost: cost == 0 ? "FREE" : "$\(Int(cost))",
            costValue: cost,
            bulkBilling: bulkBilling,
            latitude: lat,
            longitude: lng,
            type: category
        )
    }
}

private func loadGPs() -> [Clinic] {
    guard let url = Bundle.main.url(forResource: "gps", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let json = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]]
    else { return [] }
    
    return json.compactMap { dict in
        guard let name = dict["name"] as? String,
              let address = dict["address"] as? String,
              let phone = dict["phone"] as? String,
              let lat = dict["latitude"] as? Double,
              let lng = dict["longitude"] as? Double,
              let bulkBilling = dict["bulk_billing"] as? Bool,
              let cost = dict["cost"] as? Double
        else { return nil }
        return Clinic(
            name: name,
            address: address,
            phone: phone,
            cost: cost == 0 ? "FREE" : "$\(Int(cost))",
            costValue: cost,
            bulkBilling: bulkBilling,
            latitude: lat,
            longitude: lng,
            type: "GP"
        )
    }
}

private func loadSpecialists() -> [Clinic] {
    guard let url = Bundle.main.url(forResource: "specialists", withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let json = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]]
    else { return [] }
    
    return json.compactMap { dict in
        guard let name = dict["name"] as? String,
              let address = dict["address"] as? String,
              let phone = dict["phone"] as? String,
              let lat = dict["latitude"] as? Double,
              let lng = dict["longitude"] as? Double,
              let bulkBilling = dict["bulk_billing"] as? Bool,
              let specialist = dict["specialist"] as? String
        else { return nil }
        
        let cost = dict["cost"] as? Double ?? 0.0
        
        return Clinic(
            name: name,
            address: address,
            phone: phone,
            cost: cost == 0 ? "FREE" : "$\(Int(cost))",
            costValue: cost,
            bulkBilling: bulkBilling,
            latitude: lat,
            longitude: lng,
            type: specialist
        )
    }
}
