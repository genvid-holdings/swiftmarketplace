//
//  SwiftMarketplaceApp.swift
//  SwiftMarketplace
//
//  Created by Fabien Ninoles on 2025-06-02.
//

import SwiftUI

import MarketplaceKit

extension AppDistributor {
    static func getMarketplaceName() async -> String {
        do {
            print("accessing current")
            let current = try await AppDistributor.current
            print("current obtained")
            switch(current) {
            case .appStore:
                return "AppStore"
            case .testFlight:
                return "TestFlight"
            case .other:
                return "Other"
            case .marketplace(let store):
                return store
            case .web:
                return "Web"
            default:
                return "Unknown"
            }
        } catch {
            return "Exception: \(error)"
        }
    }
}

struct ContentView: View {
    @State var marketplace = "<unset>"
    
    var body: some View {
        VStack {
            Text("\(marketplace)")
        }
        .padding()
        
        Button("Refresh") {
            Task {
                print("Fetching market place");
                marketplace = await AppDistributor.getMarketplaceName()
                print("Marketplace fetched: \(marketplace)")
            }
        }.buttonStyle(.borderedProminent)
    }
}

@main
struct SwiftMarketplaceApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
