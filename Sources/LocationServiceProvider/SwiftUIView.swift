//
//  SwiftUIView.swift
//  LocationServiceProvider
//
//  Created by Kumar, Karun (893) (EXT) on 07/04/26.
//

import SwiftUI
import Combine


struct SwiftUIView: View {
    private let locationProvider = LocationServiceProvider()
    
        @State private var tokens: Set<AnyCancellable> = []
        @State private var coordinates: (lat: Double, lon: Double) = (0, 0)
        @State private var showDeniedAlert = false
    
    var body: some View {
          VStack(spacing: 20) {
              Text("Latitude: \(coordinates.lat)")
              Text("Longitude: \(coordinates.lon)")
          }
          .onAppear {
              observeLocation()
              locationProvider.requestLocation()
          }
          .alert("Location Permission Denied", isPresented: $showDeniedAlert) {
              
              Button("Open Settings") {
                  openSettings()
              }
              
              Button("Cancel", role: .cancel) { }
              
          } message: {
              Text("Go to Settings → Location → Allow access")
          }
      }
      
      private func observeLocation() {
          
          locationProvider.coordinatesPublisher
              .receive(on: DispatchQueue.main)
              .sink { completion in
                  if case .failure(let error) = completion {
                      print("Error:", error.localizedDescription)
                  }
              } receiveValue: { location in
                  coordinates = (location.latitude, location.longitude)
              }
              .store(in: &tokens)
          
          locationProvider.authorizationDeniedPublisher
              .receive(on: DispatchQueue.main)
              .sink {
                  showDeniedAlert = true
              }
              .store(in: &tokens)
      }
      
      private func openSettings() {
          guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
          UIApplication.shared.open(url)
      }
}

#Preview {
    SwiftUIView()
}
