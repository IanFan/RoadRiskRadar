import Foundation

public struct TrafficAccidentModel: Identifiable, Equatable, Sendable {
    public let id: String
    public let coordinate: GeoCoordinateModel
    public let severity: AccidentSeverityEnum
    public let sourceType: AccidentSourceTypeEnum
    public let occurredAt: Date?
    public let title: String

    public init(
        id: String,
        coordinate: GeoCoordinateModel,
        severity: AccidentSeverityEnum,
        sourceType: AccidentSourceTypeEnum,
        occurredAt: Date?,
        title: String
    ) {
        self.id = id
        self.coordinate = coordinate
        self.severity = severity
        self.sourceType = sourceType
        self.occurredAt = occurredAt
        self.title = title
    }
}
