import Foundation

public struct AccidentRiskResultModel: Equatable, Sendable {
    public let level: RiskLevelEnum
    public let score: Int
    public let nearbyCount: Int
    public let message: String
    public let nearbyAccidents: [TrafficAccidentModel]

    public init(
        level: RiskLevelEnum,
        score: Int,
        nearbyCount: Int,
        message: String,
        nearbyAccidents: [TrafficAccidentModel]
    ) {
        self.level = level
        self.score = score
        self.nearbyCount = nearbyCount
        self.message = message
        self.nearbyAccidents = nearbyAccidents
    }
}
