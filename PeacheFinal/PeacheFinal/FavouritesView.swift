import SwiftUI

struct FavouritesView: View {
    @EnvironmentObject var favourites: FavouritesManager

    let allClinics: [Clinic] = loadClinics()
    let clinicImages = ["Australian-Skin", "cbdphysio", "centralmelbspecialists", "Front_of_building", "southbank dietetics"]

    var favouritedClinics: [Clinic] {
        allClinics.filter { favourites.isFavourited($0) }
    }

    func clinicImage(for clinic: Clinic) -> String {
        let index = abs(clinic.name.hashValue) % clinicImages.count
        return clinicImages[index]
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color(hex: "FBEEE2")
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Text("My Care Team")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                        Spacer()
                        Image(systemName: "heart.fill")
                            .font(.system(size: 24))
                            .foregroundColor(Color(hex: "FF7E93"))
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 60)
                    .padding(.bottom, 16)
                    .background(Color(hex: "E9A08A"))

                    if favouritedClinics.isEmpty {
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: "heart.slash")
                                .font(.system(size: 48))
                                .foregroundColor(Color(hex: "E9A08A"))
                            Text("No favourites yet")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.black)
                            Text("Tap the heart on any clinic to save it here.")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 12) {
                                ForEach(favouritedClinics) { clinic in
                                    NavigationLink(destination: DetailedView(clinic: clinic).environmentObject(favourites)) {
                                        ZStack(alignment: .leading) {
                                            RoundedRectangle(cornerRadius: 16)
                                                .fill(Color.white)
                                                .frame(width: 300, height: 88)

                                            HStack(spacing: 0) {
                                                ZStack(alignment: .topLeading) {
                                                    Image(clinicImage(for: clinic))
                                                        .resizable()
                                                        .scaledToFill()
                                                        .frame(width: 93, height: 88)
                                                        .clipShape(UnevenRoundedRectangle(topLeadingRadius: 16, bottomLeadingRadius: 16, bottomTrailingRadius: 0, topTrailingRadius: 0))

                                                    Image(clinic.costTier)
                                                        .resizable()
                                                        .scaledToFit()
                                                        .frame(width: 91, height: 33)
                                                }

                                                VStack(alignment: .leading, spacing: 4) {
                                                    Text(clinic.name)
                                                        .font(.system(size: 13, weight: .semibold))
                                                        .foregroundColor(.black)
                                                        .lineLimit(2)
                                                    Text(clinic.type)
                                                        .font(.system(size: 11))
                                                        .foregroundColor(Color(hex: "E9A08A"))
                                                        .lineLimit(1)
                                                    Text(clinic.address)
                                                        .font(.system(size: 11))
                                                        .foregroundColor(.gray)
                                                        .lineLimit(1)
                                                    Text(clinic.cost)
                                                        .font(.system(size: 11, weight: .semibold))
                                                        .foregroundColor(clinic.bulkBilling ? Color(hex: "2a9d4a") : Color(hex: "D84A3E"))
                                                }
                                                .padding(.horizontal, 10)
                                                .frame(width: 207, alignment: .leading)
                                            }
                                            .frame(width: 300, height: 88)
                                        }
                                    }
                                }
                            }
                            .padding(.top, 12)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    FavouritesView()
        .environmentObject(FavouritesManager())
}
