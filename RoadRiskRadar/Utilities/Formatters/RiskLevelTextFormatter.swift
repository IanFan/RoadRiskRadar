import Foundation
import RoadRiskCore

enum RiskLevelTextFormatter {
    
    static func text(for level: RiskLevelEnum) -> String {
        switch level {
        case .none:
            return "無"
        case .low:
            return "低"
        case .medium:
            return "中"
        case .high:
            return "高"
        }
    }
}
