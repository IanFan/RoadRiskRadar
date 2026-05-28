import Foundation
import RoadRiskCore

final class TDXAccidentDataService: AccidentDataProviding {
    
    func fetchLatestAccidents() async throws -> [TrafficAccidentModel] {
        // TODO:
        // 1. 取得 TDX Access Token
        // 2. 呼叫交通事故 / 道路事件 API
        // 3. Decode DTO
        // 4. Convert DTO -> TrafficAccidentModel
        return []
    }
    
    func fetchHistoricalAccidents() async throws -> [TrafficAccidentModel] {
        // TODO:
        // 1. 下載歷史事故資料
        // 2. Decode JSON / CSV
        // 3. Convert DTO -> TrafficAccidentModel
        return []
    }
}
