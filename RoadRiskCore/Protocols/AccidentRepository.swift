import Foundation

public protocol AccidentRepository {
    func save(_ accidents: [TrafficAccidentModel]) async throws

    func findNearby(
        center: GeoCoordinateModel,
        radiusInMeters: Double
    ) async throws -> [TrafficAccidentModel]
}
