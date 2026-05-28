import Foundation
import RoadRiskCore

final class MockLocationService: LocationProviding {

    func requestPermissionIfNeeded() {}

    func getCurrentLocation() async throws -> UserLocationModel {
        UserLocationModel(
            coordinate: GeoCoordinateModel(
                latitude: 25.0330,
                longitude: 121.5654
            ),
            horizontalAccuracy: 10,
            timestamp: Date()
        )
    }
}
