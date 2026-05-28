import Foundation
import RoadRiskCore

enum RoadRiskModuleFactory {
    
    static func makeRoadRiskCheckViewController() -> RoadRiskCheckViewController {
        let viewModel = makeRoadRiskCheckViewModel()
        return RoadRiskCheckViewController(viewModel: viewModel)
    }
    
    static func makeRoadRiskCheckViewModel() -> RoadRiskCheckViewModel {
        // Prototype 第一階段先用 mock
        let locationProvider = MockLocationService() // CoreLocationService()
        let accidentDataProvider = MockAccidentDataService() // TDXAccidentDataService()
        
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
