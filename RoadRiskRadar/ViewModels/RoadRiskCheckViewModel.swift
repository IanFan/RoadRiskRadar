import Foundation
import RoadRiskCore

@MainActor
final class RoadRiskCheckViewModel {

    var onStateChanged: (() -> Void)?

    private(set) var isLoading: Bool = false {
        didSet { onStateChanged?() }
    }

    private(set) var riskLevelText: String = "-" {
        didSet { onStateChanged?() }
    }

    private(set) var nearbyCountText: String = "-" {
        didSet { onStateChanged?() }
    }

    private(set) var displayMessage: String = "尚未檢查" {
        didSet { onStateChanged?() }
    }

    private(set) var userLocation: UserLocationModel? {
        didSet { onStateChanged?() }
    }

    private(set) var nearbyAccidents: [TrafficAccidentModel] = [] {
        didSet { onStateChanged?() }
    }

    private let accidentRiskUseCase: AccidentRiskUseCase

    init(accidentRiskUseCase: AccidentRiskUseCase) {
        self.accidentRiskUseCase = accidentRiskUseCase
    }

    func checkNearbyRisk() async {
        isLoading = true

        do {
            let result = try await accidentRiskUseCase.runOnce(
                radiusInMeters: 1000
            )

            riskLevelText = RiskLevelTextFormatter.text(for: result.level)
            nearbyCountText = "\(result.nearbyCount)"
            displayMessage = result.message
            nearbyAccidents = result.nearbyAccidents

            // 如果你的 AccidentRiskResultModel 裡目前沒有 userLocation，
            // 建議回 RoadRiskCore 加上 userLocation。
            userLocation = result.userLocation

        } catch {
            riskLevelText = "-"
            nearbyCountText = "-"
            nearbyAccidents = []
            displayMessage = "取得風險資料失敗：\(error.localizedDescription)"
        }

        isLoading = false
    }
}
