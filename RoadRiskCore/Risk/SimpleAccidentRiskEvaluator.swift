import Foundation

public final class SimpleAccidentRiskEvaluator {
    public init() {}

    public func evaluate(
        userLocation: UserLocationModel,
        nearbyAccidents: [TrafficAccidentModel]
    ) -> AccidentRiskResultModel {
        let score = nearbyAccidents.reduce(0) { partialResult, accident in
            partialResult + scoreOf(accident.severity)
        }

        let level = riskLevel(for: score)

        return AccidentRiskResultModel(
            userLocation: userLocation,
            level: level,
            score: score,
            nearbyCount: nearbyAccidents.count,
            message: message(level: level, count: nearbyAccidents.count),
            nearbyAccidents: nearbyAccidents
        )
    }

    private func scoreOf(_ severity: AccidentSeverityEnum) -> Int {
        switch severity {
        case .a1:
            return 100
        case .a2:
            return 60
        case .a3:
            return 25
        case .hotspot:
            return 20
        case .unknown:
            return 10
        }
    }

    private func riskLevel(for score: Int) -> RiskLevelEnum {
        if score >= 100 {
            return .high
        } else if score >= 60 {
            return .medium
        } else if score > 0 {
            return .low
        } else {
            return .none
        }
    }

    private func message(level: RiskLevelEnum, count: Int) -> String {
        switch level {
        case .none:
            return "附近未偵測到交通事故風險"
        case .low:
            return "附近有 \(count) 筆低度交通風險"
        case .medium:
            return "附近有 \(count) 筆交通事故，請注意路況"
        case .high:
            return "附近有高風險交通事故，請減速並注意安全"
        }
    }
}
