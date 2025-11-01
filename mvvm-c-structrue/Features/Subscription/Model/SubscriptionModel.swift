//
//  SubscriptionModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation

struct SubscriptionPlan {
    let id: String
    let name: String
    let price: Double
    let duration: String // e.g., "1 Month", "3 Months", "1 Year"
    let features: [String]
}

struct SubscriptionStatus {
    let isSubscribed: Bool
    let currentPlan: SubscriptionPlan?
    let expiryDate: Date?
}

