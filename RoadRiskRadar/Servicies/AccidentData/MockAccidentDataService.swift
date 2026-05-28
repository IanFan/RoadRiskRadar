import Foundation
import RoadRiskCore

final class MockAccidentDataService: AccidentDataProviding {

    func fetchLatestAccidents() async throws -> [TrafficAccidentModel] {
        [
            TrafficAccidentModel(
                id: "mock-a1-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.03335,
                    longitude: 121.56520
                ),
                severity: .a1,
                sourceType: .latest,
                occurredAt: Date(),
                title: "模擬 A1 死亡事故"
            ),
            TrafficAccidentModel(
                id: "mock-a2-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.03420,
                    longitude: 121.56590
                ),
                severity: .a2,
                sourceType: .latest,
                occurredAt: Date(),
                title: "模擬 A2 受傷事故"
            ),
            TrafficAccidentModel(
                id: "mock-a3-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.03270,
                    longitude: 121.56620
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
                id: "mock-hotspot-001",
                coordinate: GeoCoordinateModel(
                    latitude: 25.03500,
                    longitude: 121.56680
                ),
                severity: .hotspot,
                sourceType: .historical,
                occurredAt: nil,
                title: "模擬歷史事故熱點"
            ),
            TrafficAccidentModel(
                id: "mock-hotspot-002",
                coordinate: GeoCoordinateModel(
                    latitude: 25.03190,
                    longitude: 121.56470
                ),
                severity: .hotspot,
                sourceType: .historical,
                occurredAt: nil,
                title: "模擬高風險路口"
            )
        ]
    }
}
