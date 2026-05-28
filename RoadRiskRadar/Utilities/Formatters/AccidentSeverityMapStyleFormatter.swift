import UIKit
import GoogleMaps
import RoadRiskCore

enum AccidentSeverityMapStyleFormatter {

    static func markerColor(for severity: AccidentSeverityEnum) -> UIColor {
        switch severity {
        case .a1:
            return .systemRed
        case .a2:
            return .systemOrange
        case .a3:
            return .systemYellow
        case .hotspot:
            return .systemPurple
        case .unknown:
            return .systemGray
        @unknown default:
            return .systemGray
        }
    }

    static func title(for severity: AccidentSeverityEnum) -> String {
        switch severity {
        case .a1:
            return "A1 死亡事故"
        case .a2:
            return "A2 受傷事故"
        case .a3:
            return "A3 財損事故"
        case .hotspot:
            return "歷史事故熱點"
        case .unknown:
            return "未知事故"
        @unknown default:
            return "未知事故"
        }
    }

    static func markerIcon(for severity: AccidentSeverityEnum) -> UIImage {
        GMSMarker.markerImage(
            with: markerColor(for: severity)
        )
    }
}
