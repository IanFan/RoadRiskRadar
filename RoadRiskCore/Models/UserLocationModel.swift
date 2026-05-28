import Foundation

public struct UserLocationModel: Equatable, Sendable {
    public let coordinate: GeoCoordinateModel
    public let horizontalAccuracy: Double?
    public let timestamp: Date

    public init(
        coordinate: GeoCoordinateModel,
        horizontalAccuracy: Double?,
        timestamp: Date
    ) {
        self.coordinate = coordinate
        self.horizontalAccuracy = horizontalAccuracy
        self.timestamp = timestamp
    }
}
