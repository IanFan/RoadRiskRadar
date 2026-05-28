import Foundation

public protocol LocationProviding {
    func requestPermissionIfNeeded()
    func getCurrentLocation() async throws -> UserLocationModel
}
