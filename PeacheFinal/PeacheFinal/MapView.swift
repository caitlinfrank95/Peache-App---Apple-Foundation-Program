import SwiftUI
import MapKit

struct MapView: View {
    var initialSearch: String = ""
    @State private var clinics: [Clinic] = loadClinics()
    @State private var searchText = ""
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: -37.8136, longitude: 144.9631),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    @State private var selectedClinic: Clinic?
    @State private var isExpanded: Bool = false
    @State private var showListView: Bool = false
    @Environment(\.dismiss) private var dismiss

    let clinicImages = ["Australian-Skin", "cbdphysio", "centralmelbspecialists", "Front_of_building", "southbank dietetics"]

    var filteredClinics: [Clinic] {
        if searchText.isEmpty { return clinics }
        let q = searchText.lowercased()
        return clinics.filter {
            $0.name.lowercased().contains(q) ||
            $0.type.lowercased().contains(q) ||
            $0.address.lowercased().contains(q)
        }
    }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                if showListView {
                    listView
                        .transition(.move(edge: .bottom))
                } else {
                    mapView(geo: geo)
                        .transition(.move(edge: .bottom))
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.8), value: showListView)
            .ignoresSafeArea()
        }
        .ignoresSafeArea()
        .onAppear {
            if !initialSearch.isEmpty {
                searchText = initialSearch
            }
        }
    }

    func clinicImage(for clinic: Clinic) -> String {
        let index = abs(clinic.name.hashValue) % clinicImages.count
        return clinicImages[index]
    }

    // MARK: - Clinic Row
    func clinicRow(clinic: Clinic) -> some View {
        NavigationLink(destination: DetailedView(clinic: clinic)) {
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

    // MARK: - Map View
    func mapView(geo: GeometryProxy) -> some View {
        NavigationStack {
            ZStack(alignment: .top) {

                Map(position: $position) {
                    ForEach(filteredClinics) { clinic in
                        Annotation(clinic.name, coordinate: clinic.coordinate, anchor: .bottom) {
                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedClinic = selectedClinic == clinic ? nil : clinic
                                }
                            } label: {
                                VStack(spacing: 2) {
                                    if selectedClinic == clinic {
                                        Text(clinic.name)
                                            .font(.caption2.weight(.semibold))
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(.regularMaterial, in: Capsule())
                                            .shadow(radius: 2, y: 1)
                                            .transition(.opacity.combined(with: .scale))
                                    }
                                    Image(clinic.costTier)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 50, height: 22)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .ignoresSafeArea()

                // TOP BAR
                VStack(spacing: 12) {
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                                .padding(10)
                                .background(.white.opacity(0.9))
                                .clipShape(Circle())
                        }

                        Spacer()

                        Text(searchText.isEmpty ? "Clinics near you" : "\(filteredClinics.count) results")
                            .font(.system(size: 17, weight: .semibold))
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(.white.opacity(0.9))
                            .clipShape(Capsule())

                        Spacer()

                        Spacer()
                            .frame(width: 36)
                    }

                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search GP, specialist, screening...", text: $searchText)
                            .foregroundColor(.black)
                            .tint(.black)
                            .onChange(of: searchText) { _ in
                                selectedClinic = nil
                                if !filteredClinics.isEmpty {
                                    withAnimation {
                                        position = .region(MKCoordinateRegion(
                                            center: filteredClinics[0].coordinate,
                                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                                        ))
                                    }
                                }
                            }
                        if !searchText.isEmpty {
                            Button {
                                searchText = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .padding(.horizontal, 4)
                }
                .padding(.horizontal, 16)
                .padding(.top, 60)
                .padding(.bottom, 16)
                .frame(width: geo.size.width)
                .background(Color(hex: "E9A08A"))

                // SOLID COLOUR BLOCK AT VERY BOTTOM
                VStack {
                    Spacer()
                    (isExpanded ? Color(hex: "FBEEE2") : Color(hex: "E9A08A"))
                        .frame(width: geo.size.width, height: geo.safeAreaInsets.bottom + 180)
                }
                .ignoresSafeArea()

                // BOTTOM PULL UP BAR
                VStack(spacing: 0) {
                    Spacer()

                    VStack(spacing: 0) {

                        if isExpanded {
                            VStack(spacing: 12) {
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(Color.gray.opacity(0.5))
                                    .frame(width: 40, height: 5)
                                    .padding(.top, 12)

                                HStack {
                                    Button {
                                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                            isExpanded = false
                                        }
                                    } label: {
                                        Image(systemName: "chevron.down")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(.black)
                                            .padding(10)
                                            .background(.white.opacity(0.9))
                                            .clipShape(Circle())
                                    }

                                    Spacer()

                                    Text(searchText.isEmpty ? "Nearby Clinics" : "\(filteredClinics.count) results")
                                        .font(.system(size: 17, weight: .semibold))
                                        .padding(.horizontal, 20)
                                        .padding(.vertical, 12)
                                        .background(.white.opacity(0.9))
                                        .clipShape(Capsule())

                                    Spacer()

                                    Spacer()
                                        .frame(width: 36)
                                }
                                .padding(.horizontal, 16)
                            }
                            .frame(width: geo.size.width, height: 144)
                            .background(Color(hex: "E9A08A"))

                            VStack(spacing: 6) {
                                Text("Consultation fees*")
                                    .font(.system(size: 15))
                                    .foregroundColor(Color(hex: "3B1F0E"))
                                    .multilineTextAlignment(.center)

                                HStack(spacing: 8) {
                                    Image("$")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 86, height: 32)
                                    Image("$$")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 86, height: 32)
                                    Image("$$$")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 86, height: 32)
                                    Image("$$$$")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 86, height: 32)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 8)
                            .padding(.bottom, 4)
                            .background(Color(hex: "FBEEE2"))

                            ScrollView {
                                LazyVStack(spacing: 12) {
                                    ForEach(filteredClinics) { clinic in
                                        clinicRow(clinic: clinic)
                                    }
                                }
                                .padding(.top, 8)
                                .padding(.bottom, 20)
                            }
                            .background(Color(hex: "FBEEE2"))

                        } else {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color.gray.opacity(0.5))
                                .frame(width: 40, height: 5)
                                .padding(.top, 12)

                            if let clinic = selectedClinic {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(clinic.name)
                                        .font(.system(size: 16, weight: .bold))
                                        .foregroundColor(.black)
                                    Text(clinic.type)
                                        .font(.system(size: 12))
                                        .foregroundColor(Color(hex: "E9A08A"))
                                    Text(clinic.address)
                                        .font(.system(size: 12))
                                        .foregroundColor(Color(hex: "3B1F0E"))
                                    HStack {
                                        Image(clinic.costTier)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 70, height: 26)
                                        Spacer()
                                        Text(clinic.phone)
                                            .font(.system(size: 12))
                                            .foregroundColor(Color(hex: "3B1F0E"))
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.top, 6)
                            } else {
                                Text(searchText.isEmpty ? "Over 20+ specialist clinics" : "\(filteredClinics.count) clinics found")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.black)
                                    .padding(.top, 16)
                            }

                            Spacer()
                        }
                    }
                    .frame(width: geo.size.width, height: isExpanded ? geo.size.height + geo.safeAreaInsets.top + geo.safeAreaInsets.bottom : 180)
                    .background(isExpanded ? Color(hex: "FBEEE2") : Color(hex: "E9A08A"))
                    .clipShape(UnevenRoundedRectangle(topLeadingRadius: isExpanded ? 0 : 24, bottomLeadingRadius: 0, bottomTrailingRadius: 0, topTrailingRadius: isExpanded ? 0 : 24))
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: isExpanded)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                    if value.translation.height < -50 {
                                        if isExpanded {
                                            showListView = true
                                            isExpanded = false
                                        } else {
                                            isExpanded = true
                                        }
                                    } else if value.translation.height > 50 {
                                        isExpanded = false
                                    }
                                }
                            }
                    )
                }
            }
            .navigationBarHidden(true)
        }
        .ignoresSafeArea()
    }

    // MARK: - List View
    var listView: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color(hex: "FBEEE2")
                    .ignoresSafeArea()

                VStack(spacing: 0) {

                    HStack {
                        Button {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                showListView = false
                            }
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                                .padding(10)
                                .background(.white.opacity(0.9))
                                .clipShape(Circle())
                        }

                        Spacer()

                        Text(searchText.isEmpty ? "All Clinics" : "\(filteredClinics.count) results")
                            .font(.system(size: 17, weight: .semibold))

                        Spacer()

                        Spacer()
                            .frame(width: 36)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 60)
                    .padding(.bottom, 16)
                    .background(Color(hex: "E9A08A"))

                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search GP, specialist, screening...", text: $searchText)
                            .foregroundColor(.black)
                            .tint(.black)
                        if !searchText.isEmpty {
                            Button {
                                searchText = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)

                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredClinics) { clinic in
                                clinicRow(clinic: clinic)
                            }
                        }
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    MapView()
}
