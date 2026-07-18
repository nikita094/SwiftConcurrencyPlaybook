//
//  ContentView.swift
//  SwiftConcurrencyPlaybook
//
//  Created by Prit Kothadiya on 19/07/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            List
            {
                NavigationLink("Async / Await"){
                    AsyncAwaitView()
                }
                NavigationLink("Task") {
                    Text("Coming Soon")
                }
                
                NavigationLink("Task Group") {
                    Text("Coming Soon")
                }
                
                NavigationLink("Actors") {
                    Text("Coming Soon")
                }
                NavigationLink("MainActor") {
                    Text("Coming Soon")
                }
                
                NavigationLink("Cancellation") {
                    Text("Coming Soon")
                }
            }
            
        }.navigationTitle("Swift Concurrency")
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
