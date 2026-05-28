import Foundation
import RoadRiskCore

final class MockAccidentDataService: AccidentDataProviding {
    
    func fetchLatestAccidents() async throws -> [TrafficAccidentModel] {
        [
            TrafficAccidentModel(
                id: "latest-a2-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.0335,
                    longitude: 121.5654
                ),
                severity: .a2,
                sourceType: .latest,
                occurredAt: Date(),
                title: "模擬 A2 受傷事故"
            ),
            TrafficAccidentModel(
                id: "latest-a3-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.0340,
                    longitude: 121.5658
                ),
                severity: .a3,
                sourceType: .latest,
                occurredAt: Date(),
                title: "模擬 A3 財損事故"
            )
        ]
    }
    
    func fetchHistoricalAccidents() async throws -> [TrafficAccidentModel] {
        [
            TrafficAccidentModel(
                id: "history-hotspot-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.0350,
                    longitude: 121.5660
                ),
                severity: .hotspot,
                sourceType: .historical,
                occurredAt: nil,
                title: "模擬歷史事故熱點"
            )
        ]
    }
}
