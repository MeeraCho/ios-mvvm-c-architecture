//
//  AuthenticationViewModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation
import Combine

@MainActor
class AuthenticationViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private weak var coordinator: AuthenticationCoordinator?
    
    init(coordinator: AuthenticationCoordinator) {
        self.coordinator = coordinator
    }
    
    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please fill in all fields"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // Simulate authentication
        Task {
            try? await Task.sleep(nanoseconds: 1_500_000_000) // 1.5 seconds
            
            // Mock authentication logic
            if isValidCredentials(email: email, password: password) {
                isLoading = false
                coordinator?.didCompleteAuthentication()
            } else {
                isLoading = false
                errorMessage = "Invalid credentials"
            }
        }
    }
    
    private func isValidCredentials(email: String, password: String) -> Bool {
        // Mock validation - in real app, this would call an API
        return !email.isEmpty && password.count >= 6
    }
}

