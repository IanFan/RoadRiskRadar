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
    
    private let accidentRiskUseCase: AccidentRiskUseCase
    
    init(accidentRiskUseCase: AccidentRiskUseCase) {
        self.accidentRiskUseCase = accidentRiskUseCase
    }
    
    func checkNearbyRisk() async {
        isLoading = true
        
        do {
            let result = try await accidentRiskUseCase.runOnce(
                radiusInMeters: 500
            )
            
            riskLevelText = RiskLevelTextFormatter.text(for: result.level)
            nearbyCountText = "\(result.nearbyCount)"
            displayMessage = result.message
            
        } catch {
            riskLevelText = "-"
            nearbyCountText = "-"
            displayMessage = "取得風險資料失敗：\(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
