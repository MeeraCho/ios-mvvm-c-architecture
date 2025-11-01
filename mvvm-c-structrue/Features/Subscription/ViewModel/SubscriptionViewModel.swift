//
//  SubscriptionViewModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation
import Combine

@MainActor
class SubscriptionViewModel: ObservableObject {
    @Published var selectedPlan: SubscriptionPlan?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    let availablePlans: [SubscriptionPlan] = [
        SubscriptionPlan(
            id: "monthly",
            name: "Monthly",
            price: 9.99,
            duration: "1 Month",
            features: ["Unlimited quizzes", "Premium content", "Ad-free experience"]
        ),
        SubscriptionPlan(
            id: "quarterly",
            name: "Quarterly",
            price: 24.99,
            duration: "3 Months",
            features: ["Unlimited quizzes", "Premium content", "Ad-free experience", "20% savings"]
        ),
        SubscriptionPlan(
            id: "yearly",
            name: "Yearly",
            price: 79.99,
            duration: "1 Year",
            features: ["Unlimited quizzes", "Premium content", "Ad-free experience", "33% savings"]
        )
    ]
    
    private weak var coordinator: SubscriptionCoordinator?
    
    init(coordinator: SubscriptionCoordinator) {
        self.coordinator = coordinator
    }
    
    func selectPlan(_ plan: SubscriptionPlan) {
        selectedPlan = plan
    }
    
    func subscribe() {
        guard let plan = selectedPlan else {
            errorMessage = "Please select a subscription plan"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // Simulate subscription process
        Task {
            try? await Task.sleep(nanoseconds: 1_500_000_000) // 1.5 seconds
            
            // Mock subscription logic
            isLoading = false
            coordinator?.didCompleteSubscription()
        }
    }
    
    func skipSubscription() {
        // Allow skipping subscription (go to quiz home anyway)
        coordinator?.didCompleteSubscription()
    }
}

