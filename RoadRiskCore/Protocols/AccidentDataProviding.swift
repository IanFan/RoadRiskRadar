import Foundation

public protocol AccidentDataProviding {
    func fetchLatestAccidents() async throws -> [TrafficAccidentModel]
    func fetchHistoricalAccidents() async throws -> [TrafficAccidentModel]
}
