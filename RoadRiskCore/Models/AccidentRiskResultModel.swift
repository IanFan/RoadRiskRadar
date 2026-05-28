import Foundation

public struct AccidentRiskResultModel: Equatable, Sendable {
    public let userLocation: UserLocationModel
    public let level: RiskLevelEnum
    public let score: Int
    public let nearbyCount: Int
    public let message: String
    public let nearbyAccidents: [TrafficAccidentModel]

    public init(
        userLocation: UserLocationModel,
        level: RiskLevelEnum,
        score: Int,
        nearbyCount: Int,
        message: String,
        nearbyAccidents: [TrafficAccidentModel]
    ) {
        self.userLocation = userLocation
        self.level = level
        self.score = score
        self.nearbyCount = nearbyCount
        self.message = message
        self.nearbyAccidents = nearbyAccidents
    }
}
