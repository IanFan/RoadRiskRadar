import Foundation
import RoadRiskCore

enum RoadRiskModuleFactory {
    
    static func makeRoadRiskCheckViewController() -> RoadRiskCheckViewController {
        let viewModel = makeRoadRiskCheckViewModel()
        return RoadRiskCheckViewController(viewModel: viewModel)
    }
    
    static func makeRoadRiskCheckViewModel() -> RoadRiskCheckViewModel {
        let locationProvider = CoreLocationService()
        
        // Prototype 第一階段先用 mock
        let accidentDataProvider = MockAccidentDataService()
        
        // 之後要接 TDX 時，改成：
        // let accidentDataProvider = TDXAccidentDataService()
        
        let accidentRepository = InMemoryAccidentRepository()
        let riskEvaluator = SimpleAccidentRiskEvaluator()
        
        let useCase = AccidentRiskUseCase(
            locationProvider: locationProvider,
            accidentDataProvider: accidentDataProvider,
            accidentRepository: accidentRepository,
            riskEvaluator: riskEvaluator
        )
        
        return RoadRiskCheckViewModel(
            accidentRiskUseCase: useCase
        )
    }
}
