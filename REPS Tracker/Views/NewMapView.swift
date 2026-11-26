//
//  MainTabView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import SwiftUI
import SwiftData
import MapKit
import CoreLocation


struct NewMapView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0090),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Map(coordinateRegion: $region, showsUserLocation: true, userTrackingMode: .constant(.follow))
                .ignoresSafeArea(edges: .top)
                .onChange(of: locationManager.location) { newLocation in
                    if let loc = newLocation {
                        region = MKCoordinateRegion(
                            center: loc.coordinate,
                            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                        )
                    }
                }
            
            VStack(alignment: .trailing, spacing: 8) {
                if locationManager.authorizationStatus == .denied || locationManager.authorizationStatus == .restricted {
                    Text("Location access denied. Enable in Settings.")
                        .font(.footnote)
                        .padding(8)
                        .background(.thinMaterial)
                        .cornerRadius(8)
                        .padding([.leading, .trailing, .top])
                }
                
                Button {
                    if let loc = locationManager.location {
                        region.center = loc.coordinate
                    } else {
                        locationManager.requestPermission()
                    }
                } label: {
                    Image(systemName: "location.fill")
                        .foregroundStyle(.primary)
                        .padding(10)
                        .background(Circle().fill(.ultraThinMaterial))
                }
                .accessibilityLabel("Center on my location")
                .padding()
            }
        }
    }
    
    
    final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
        private let manager = CLLocationManager()
        
        @Published var authorizationStatus: CLAuthorizationStatus = .notDetermined
        @Published var location: CLLocation?
        
        override init() {
            super.init()
            manager.delegate = self
            manager.desiredAccuracy = kCLLocationAccuracyBest
            manager.distanceFilter = kCLDistanceFilterNone
            authorizationStatus = manager.authorizationStatus
            handleAuthorization(status: authorizationStatus)
        }
        
        func requestPermission() {
            manager.requestWhenInUseAuthorization()
        }
        
        private func handleAuthorization(status: CLAuthorizationStatus) {
            switch status {
            case .authorizedAlways, .authorizedWhenInUse:
                manager.startUpdatingLocation()
            case .notDetermined:
                manager.requestWhenInUseAuthorization()
            default:
                manager.stopUpdatingLocation()
            }
        }
        
        func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
            let status = manager.authorizationStatus
            DispatchQueue.main.async {
                self.authorizationStatus = status
                self.handleAuthorization(status: status)
            }
        }
        
        func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            guard let loc = locations.last else { return }
            DispatchQueue.main.async {
                self.location = loc
            }
        }
        
        func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
            // Handle location errors if needed
        }
    }
    
}
