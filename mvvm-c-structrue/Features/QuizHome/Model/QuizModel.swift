//
//  QuizModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation

struct Quiz {
    let id: String
    let title: String
    let description: String
    let category: String
    let difficulty: Difficulty
    let questionCount: Int
    let estimatedTime: Int // in minutes
}

enum Difficulty {
    case easy
    case medium
    case hard
    
    var displayName: String {
        switch self {
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        }
    }
    
    var color: String {
        switch self {
        case .easy: return "green"
        case .medium: return "orange"
        case .hard: return "red"
        }
    }
}

struct QuizCategory {
    let id: String
    let name: String
    let icon: String
}

