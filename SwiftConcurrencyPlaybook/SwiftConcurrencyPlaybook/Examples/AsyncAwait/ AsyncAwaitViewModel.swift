//
//   AsyncAwaitViewModel.swift
//  SwiftConcurrencyPlaybook
//
//  Created by Prit Kothadiya on 19/07/26.
//

import Foundation

@MainActor
final class AsyncAwaitViewModel: ObservableObject {
    
    @Published var user: User?
    @Published var isLoading = false
    @Published var error: String?
    
    private let service = APIService()
    
    func fetchUser() {
        
        Task {
            
            isLoading = true
            error = nil
            defer{
                
                Task { @MainActor in
                    isLoading = false
                }
            }
            
            do {
                
                user = try await service.fetchUser()
                
            } catch {
                
                self.error = error.localizedDescription
                
            }
            
        }
        
    }
    
}
