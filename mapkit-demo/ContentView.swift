//
//  ContentView.swift
//  mapkit-demo
//
//  Created by Frank Xikun Yang on 8/24/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
        span: MKCoordinateSpan(latitudeDelta: 140, longitudeDelta: 140)
    )
    
    let landmarks = [
        Landmark(name: "Beijing", coordinate: CLLocationCoordinate2D(latitude: 39.9042, longitude: 116.4074)),
        Landmark(name: "Hong Kong", coordinate: CLLocationCoordinate2D(latitude: 22.3193, longitude: 114.1694)),
        Landmark(name: "New York", coordinate: CLLocationCoordinate2D(latitude: 40.7128, longitude: -74.0060)),
        Landmark(name: "London", coordinate: CLLocationCoordinate2D(latitude: 51.5074, longitude: -0.1278)),
        Landmark(name: "Tokyo", coordinate: CLLocationCoordinate2D(latitude: 35.6895, longitude: 139.6917)),
        Landmark(name: "Sydney", coordinate: CLLocationCoordinate2D(latitude: -33.8688, longitude: 151.2093)),
        Landmark(name: "Cairo", coordinate: CLLocationCoordinate2D(latitude: 30.0444, longitude: 31.2357))
    ]
    
    var body: some View {
        Map {
           ForEach(landmarks) { landmark in
               Marker(landmark.name, coordinate: landmark.coordinate)
           }
        }
        .mapStyle(.standard)
        .mapControls {
            MapCompass()
            MapPitchToggle()
            MapScaleView()
        }
        .ignoresSafeArea()
    }
}
