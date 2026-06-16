import SwiftUI
import MapKit

struct DetailedView: View {
    let clinic: Clinic
    @EnvironmentObject var favourites: FavouritesManager
    @Environment(\.dismiss) private var dismiss
    @State private var position: MapCameraPosition

    init(clinic: Clinic) {
        self.clinic = clinic
        _position = State(initialValue: .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: clinic.latitude, longitude: clinic.longitude),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        ))
    }
    
    // Generates a consistent rating based on clinic name
    var rating: Double {
        let base = abs(clinic.name.hashValue) % 15
        return Double(base) / 10.0 + 3.5
    }
    
    var ratingString: String {
        String(format: "%.1f", rating)
    }

    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "FBEEE2")
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // Top image with back and heart buttons overlaid
                    ZStack(alignment: .bottom) {
                        Image("Australian-Skin")
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .frame(height: 220)
                            .clipped()
                            .ignoresSafeArea(edges: .top)

                        HStack {
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                    .frame(width: 44, height: 44)
                                    .background(.ultraThinMaterial)
                                    .clipShape(Circle())
                            }

                            Spacer()

                            Button {
                                favourites.toggle(clinic)
                            } label: {
                                Image(systemName: favourites.isFavourited(clinic) ? "heart.fill" : "heart")
                                    .font(.system(size: 22))
                                    .foregroundColor(favourites.isFavourited(clinic) ? Color(hex: "D84A3E") : .white)
                                    .frame(width: 44, height: 44)
                                    .background(.ultraThinMaterial)
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 16)
                    }

                    // Clinic name
                    Text(clinic.name)
                        .font(.system(size: 27, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.horizontal, 16)
                        .padding(.top, 12)

                    // Cost tier + billing info + star rating
                    HStack(alignment: .center, spacing: 12) {
                        Image(clinic.costTier)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 86, height: 32)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(clinic.bulkBilling ? "Bulk billing available" : "Out of pocket fees apply")
                                .font(.system(size: 15))
                                .foregroundColor(.black)
                            Text(clinic.cost == "FREE" ? "No cost to you" : "\(clinic.cost) consultation fee")
                                .font(.system(size: 15))
                                .foregroundColor(.black)
                        }

                        Spacer()

                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(Color(hex: "F1DE65"))
                                .font(.system(size: 15))
                            Text(ratingString)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.black)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)

                    // Description box
                    Text("This clinic offers a broad range of healthcare services delivered by experienced practitioners. Conveniently located in inner Melbourne, it provides accessible care for patients across the metropolitan area. Appointments are available during standard business hours, with additional options for those with specific referral needs. Please contact the clinic directly to confirm availability and any associated fees prior to your visit.")
                        .font(.system(size: 16))
                        .foregroundColor(.black)
                        .padding(16)
                        .frame(width: 352, alignment: .topLeading)
                        .frame(minHeight: 265)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal, 16)
                        .padding(.top, 16)

                    // Contact info box
                    VStack(alignment: .leading, spacing: 16) {

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "mappin.circle.fill")
                                .font(.system(size: 22))
                                .foregroundColor(.black)
                            Text(clinic.address)
                                .font(.system(size: 15))
                                .foregroundColor(.black)
                        }

                        HStack(alignment: .center, spacing: 12) {
                            Image(systemName: "phone.fill")
                                .font(.system(size: 22))
                                .foregroundColor(.black)
                            Text(clinic.phone)
                                .font(.system(size: 15))
                                .foregroundColor(.black)
                                .underline()
                        }

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "cross.circle.fill")
                                .font(.system(size: 22))
                                .foregroundColor(.black)
                            Text(clinic.type)
                                .font(.system(size: 15))
                                .foregroundColor(.black)
                        }
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                    // Fee disclaimer
                    Text("*Fee current from April 2026")
                        .font(.system(size: 15))
                        .foregroundColor(Color(hex: "3B1F0E"))
                        .padding(.horizontal, 16)
                        .padding(.top, 12)

                    // Interactive map
                    Map(position: $position) {
                        Annotation(clinic.name, coordinate: clinic.coordinate, anchor: .bottom) {
                            VStack(spacing: 4) {
                                Text(clinic.name)
                                    .font(.caption2.weight(.semibold))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(.regularMaterial, in: Capsule())
                                    .shadow(radius: 2, y: 1)
                                Image(systemName: "mappin.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(Color(hex: "D84A3E"))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal, 16)
                    .padding(.top, 16)

                    Spacer()
                        .frame(height: 40)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    DetailedView(clinic: Clinic(
        name: "Carlton Clinic",
        address: "192 Lygon St, Carlton VIC 3053",
        phone: "(03) 9347 5566",
        cost: "$75",
        costValue: 75,
        bulkBilling: false,
        latitude: -37.8011,
        longitude: 144.9672,
        type: "GP"
    ))
    .environmentObject(FavouritesManager())
}
