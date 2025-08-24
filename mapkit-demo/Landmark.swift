//
//  Landmark.swift
//  mapkit-demo
//
//  Created by Frank Xikun Yang on 8/24/25.
//

import Foundation
import MapKit

struct Landmark: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}
