// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import Combine
import CoreLocation


public final class LocationServiceProvider {
    
    private let service: LocationService
    
    public init() {
        self.service = LocationService()
    }
    
    // MARK: - Publishers
    
    public var coordinatesPublisher: AnyPublisher<CLLocationCoordinate2D, Error> {
        service.coordinatesPublisher.eraseToAnyPublisher()
    }
    
    public var authorizationDeniedPublisher: AnyPublisher<Void, Never> {
        service.deniedPublisher.eraseToAnyPublisher()
    }
    
    public var authorizationStatus: CLAuthorizationStatus {
        service.currentStatus
    }
    
    // MARK: - Actions
    
    public func requestLocation() {
        service.requestLocationUpdates()
    }
    
    public func stopLocation() {
        service.stopUpdating()
    }
}
