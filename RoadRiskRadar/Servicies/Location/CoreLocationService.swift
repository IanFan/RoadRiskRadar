import Foundation
import CoreLocation
import RoadRiskCore

final class CoreLocationService: NSObject, LocationProviding {
    
    private let locationManager = CLLocationManager()
    private var continuation: CheckedContinuation<UserLocationModel, Error>?
    
    override init() {
        super.init()
        
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    func requestPermissionIfNeeded() {
        switch locationManager.authorizationStatus {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
            
        case .authorizedWhenInUse, .authorizedAlways:
            break
            
        case .denied, .restricted:
            break
            
        @unknown default:
            break
        }
    }
    
    func getCurrentLocation() async throws -> UserLocationModel {
        try await withCheckedThrowingContinuation { continuation in
            self.continuation = continuation
            
            switch locationManager.authorizationStatus {
            case .notDetermined:
                locationManager.requestWhenInUseAuthorization()
                locationManager.requestLocation()
                
            case .authorizedWhenInUse, .authorizedAlways:
                locationManager.requestLocation()
                
            case .denied, .restricted:
                continuation.resume(throwing: CoreLocationServiceError.permissionDenied)
                self.continuation = nil
                
            @unknown default:
                continuation.resume(throwing: CoreLocationServiceError.unknownAuthorizationStatus)
                self.continuation = nil
            }
        }
    }
}

extension CoreLocationService: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            break
            
        case .denied, .restricted:
            continuation?.resume(throwing: CoreLocationServiceError.permissionDenied)
            continuation = nil
            
        case .notDetermined:
            break
            
        @unknown default:
            continuation?.resume(throwing: CoreLocationServiceError.unknownAuthorizationStatus)
            continuation = nil
        }
    }
    
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let location = locations.last else {
            continuation?.resume(throwing: CoreLocationServiceError.locationUnavailable)
            continuation = nil
            return
        }
        
        let userLocation = UserLocationModel(
            coordinate: GeoCoordinateModel(
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude
            ),
            horizontalAccuracy: location.horizontalAccuracy,
            timestamp: location.timestamp
        )
        
        continuation?.resume(returning: userLocation)
        continuation = nil
    }
    
    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        continuation?.resume(throwing: error)
        continuation = nil
    }
}

enum CoreLocationServiceError: LocalizedError {
    case permissionDenied
    case locationUnavailable
    case unknownAuthorizationStatus
    
    var errorDescription: String? {
        switch self {
        case .permissionDenied:
            return "定位權限未開啟，請到設定中允許定位。"
        case .locationUnavailable:
            return "目前無法取得使用者位置。"
        case .unknownAuthorizationStatus:
            return "未知的定位權限狀態。"
        }
    }
}
