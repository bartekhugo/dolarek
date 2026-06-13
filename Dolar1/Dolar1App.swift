//
//  Dolar1App.swift
//  Dolar1
//
//  Created by Bartek Hugo on 10/6/26.
//

import SwiftUI

@main
struct Dolar1App: App {
    
    private var dependencies = DIContainer()
    
    var body: some Scene {
        WindowGroup {
            ExhangeFlow(dependencies: dependencies)
        }
    }
}
