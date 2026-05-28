import Foundation

public enum AccidentSeverityEnum: Equatable, Sendable {
    case a1      // 死亡事故
    case a2      // 受傷事故
    case a3      // 財損事故
    case hotspot // 歷史事故熱點
    case unknown // 未知
}
