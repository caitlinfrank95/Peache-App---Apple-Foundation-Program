import SwiftUI

struct ContentView: View {
    @StateObject private var favourites = FavouritesManager()
    @State private var searchText = ""
    @State private var navigateToMap = false
    @State private var navigateToBreastScreening = false
    @State private var navigateToSTI = false

    var body: some View {
        TabView {
            homeTab
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            FavouritesView()
                .tabItem {
                    Label("My Care Team", systemImage: "heart.fill")
                }
        }
        .tint(Color(hex: "E9A08A"))
        .environmentObject(favourites)
    }

    var homeTab: some View {
        NavigationStack {
            ZStack {
                Color(hex: "FBEEE2")
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {

                        Image("peache")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 300, height: 50)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.horizontal)
                            .padding(.top, 10)

                        Text("Hello, Sarah!")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.horizontal)

                        // Search Bar
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("What speciality are you looking for?", text: $searchText)
                                .foregroundColor(.black)
                                .tint(.gray)
                                .onSubmit {
                                    navigateToMap = true
                                }
                            if !searchText.isEmpty {
                                Button {
                                    navigateToMap = true
                                } label: {
                                    Image(systemName: "arrow.right.circle.fill")
                                        .foregroundColor(Color(hex: "E9A08A"))
                                        .font(.system(size: 20))
                                }
                            }
                            Image(systemName: "mic.fill")
                                .foregroundColor(.gray)
                        }
                        .padding(14)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .frame(height: 56)
                        .padding(.horizontal)

                        Text("What's the fuzz?")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.horizontal)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {

                                Button {
                                    navigateToBreastScreening = true
                                } label: {
                                    Image("Rectangle 942-1")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 148)
                                        .clipShape(Circle())
                                }

                                Button {
                                    navigateToSTI = true
                                } label: {
                                    Image("Rectangle 943")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 148)
                                        .clipShape(Circle())
                                }

                                Image("Rectangle 942")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 166, height: 148)
                                    .clipShape(Circle())
                            }
                            .padding(.horizontal)
                        }

                        Text("Keep your health peachy")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.horizontal)

                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                Image("toprated")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 180, height: 250)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))

                                Image("bulkbill")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 180, height: 250)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            }

                            HStack(spacing: 12) {
                                Image("affordableclinic")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 180, height: 250)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))

                                Image("skinchecks")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 180, height: 250)
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .center)

                        Text("Your orchard")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.horizontal)

                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                VStack(spacing: 6) {
                                    Image("Front_of_building")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 80)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    Text("Carlton Clinic")
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.black)
                                        .frame(width: 166, alignment: .leading)
                                }

                                VStack(spacing: 6) {
                                    Image("cbdphysio")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 80)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    Text("CBD Physio & Wellness")
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.black)
                                        .frame(width: 166, alignment: .leading)
                                }
                            }

                            HStack(spacing: 12) {
                                VStack(spacing: 6) {
                                    Image("southbank dietetics")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 80)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    Text("Southbank Dietetics")
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.black)
                                        .frame(width: 166, alignment: .leading)
                                }

                                VStack(spacing: 6) {
                                    Image("centralmelbspecialists")
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 166, height: 80)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                    Text("Melbourne Psychiatry Group")
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.black)
                                        .frame(width: 166, alignment: .leading)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .center)

                        Spacer()
                            .frame(height: 40)
                    }
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(isPresented: $navigateToMap) {
                MapView(initialSearch: searchText)
            }
            .navigationDestination(isPresented: $navigateToBreastScreening) {
                MapView(initialSearch: "Breast Cancer Screening")
            }
            .navigationDestination(isPresented: $navigateToSTI) {
                MapView(initialSearch: "STI Screening")
            }
        }
    }
}

#Preview {
    ContentView()
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xff) / 255
        let g = Double((int >> 8) & 0xff) / 255
        let b = Double(int & 0xff) / 255
        self.init(red: r, green: g, blue: b)
    }
}
