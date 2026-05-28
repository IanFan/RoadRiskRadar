import Foundation

public final class InMemoryAccidentRepository: AccidentRepository {
    private var accidents: [TrafficAccidentModel] = []

    public init() {}

    public func save(_ accidents: [TrafficAccidentModel]) async throws {
        self.accidents = accidents
    }

    public func findNearby(
        center: GeoCoordinateModel,
        radiusInMeters: Double
    ) async throws -> [TrafficAccidentModel] {
        accidents.filter { accident in
            let distance = GeoDistanceCalculator.distanceInMeters(
                from: center,
                to: accident.coordinate
            )

            return distance <= radiusInMeters
        }
    }
}
