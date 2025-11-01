//
//  SubscriptionView.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import SwiftUI

struct SubscriptionView: View {
    @ObservedObject var viewModel: SubscriptionViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Text("Choose Your Plan")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 40)
                
                Text("Unlock all premium features")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                VStack(spacing: 16) {
                    ForEach(viewModel.availablePlans, id: \.id) { plan in
                        SubscriptionPlanCard(
                            plan: plan,
                            isSelected: viewModel.selectedPlan?.id == plan.id,
                            onSelect: {
                                viewModel.selectPlan(plan)
                            }
                        )
                    }
                }
                .padding(.horizontal, 24)
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                Button(action: {
                    viewModel.subscribe()
                }) {
                    if viewModel.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Subscribe")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .disabled(viewModel.isLoading || viewModel.selectedPlan == nil)
                .padding(.horizontal, 24)
                
                Button(action: {
                    viewModel.skipSubscription()
                }) {
                    Text("Skip for now")
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

struct SubscriptionPlanCard: View {
    let plan: SubscriptionPlan
    let isSelected: Bool
    let onSelect: () -> Void
    
    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(plan.name)
                        .font(.headline)
                    Spacer()
                    Text("$\(String(format: "%.2f", plan.price))")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                Text(plan.duration)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Divider()
                
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(plan.features, id: \.self) { feature in
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text(feature)
                                .font(.caption)
                        }
                    }
                }
            }
            .padding()
            .background(isSelected ? Color.blue.opacity(0.1) : Color(.systemGray6))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    SubscriptionView(viewModel: SubscriptionViewModel(coordinator: SubscriptionCoordinator(navigationController: UINavigationController())))
}

