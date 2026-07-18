//
//  AsyncAwaitView.swift
//  SwiftConcurrencyPlaybook
//
//  Created by Prit Kothadiya on 19/07/26.
//

import SwiftUI


struct AsyncAwaitView: View {
    @StateObject private var viewModel = AsyncAwaitViewModel()
    var body: some View {
        VStack() {
            Button("Fetch user") {
                viewModel.fetchUser()
            }
            if viewModel.isLoading {
                ProgressView()
            }
            if let user = viewModel.user {
                VStack{
                    Text(user.name)
                    Text(user.email)
                }
            }
            if let error = viewModel.error {
                
                Text(error)
                    .foregroundStyle(.red)
                
            }
            
        }.navigationTitle("Async/Await")
    }
}


struct AsyncAwaitView_Previews: PreviewProvider {
    static var previews: some View {
        AsyncAwaitView()
    }
}
