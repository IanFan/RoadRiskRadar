import Foundation

public final class AccidentRiskUseCase {
    private let locationProvider: LocationProviding
    private let accidentDataProvider: AccidentDataProviding
    private let accidentRepository: AccidentRepository
    private let riskEvaluator: SimpleAccidentRiskEvaluator

    public init(
        locationProvider: LocationProviding,
        accidentDataProvider: AccidentDataProviding,
        accidentRepository: AccidentRepository,
        riskEvaluator: SimpleAccidentRiskEvaluator
    ) {
        self.locationProvider = locationProvider
        self.accidentDataProvider = accidentDataProvider
        self.accidentRepository = accidentRepository
        self.riskEvaluator = riskEvaluator
    }

    public func runOnce(radiusInMeters: Double = 500) async throws -> AccidentRiskResultModel {
        locationProvider.requestPermissionIfNeeded()

        let userLocation = try await locationProvider.getCurrentLocation()

        let latest = try await accidentDataProvider.fetchLatestAccidents()
        let historical = try await accidentDataProvider.fetchHistoricalAccidents()

        try await accidentRepository.save(latest + historical)

        let nearby = try await accidentRepository.findNearby(
            center: userLocation.coordinate,
            radiusInMeters: radiusInMeters
        )

        return riskEvaluator.evaluate(
            userLocation: userLocation,
            nearbyAccidents: nearby
        )
    }
}
