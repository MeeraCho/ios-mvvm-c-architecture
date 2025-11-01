//
//  QuizHomeViewModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation
import Combine

@MainActor
class QuizHomeViewModel: ObservableObject {
    @Published var quizzes: [Quiz] = []
    @Published var categories: [QuizCategory] = []
    @Published var selectedCategory: String?
    @Published var isLoading: Bool = false
    
    private weak var coordinator: QuizHomeCoordinator?
    
    init(coordinator: QuizHomeCoordinator) {
        self.coordinator = coordinator
        loadData()
    }
    
    func loadData() {
        isLoading = true
        
        // Simulate data loading
        Task {
            try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
            
            // Mock data
            self.categories = [
                QuizCategory(id: "all", name: "All", icon: "list.bullet"),
                QuizCategory(id: "science", name: "Science", icon: "atom"),
                QuizCategory(id: "history", name: "History", icon: "book"),
                QuizCategory(id: "math", name: "Mathematics", icon: "function"),
                QuizCategory(id: "sports", name: "Sports", icon: "sportscourt")
            ]
            
            self.quizzes = [
                Quiz(
                    id: "1",
                    title: "Basic Science Quiz",
                    description: "Test your knowledge of fundamental science concepts",
                    category: "science",
                    difficulty: .easy,
                    questionCount: 10,
                    estimatedTime: 5
                ),
                Quiz(
                    id: "2",
                    title: "World History Challenge",
                    description: "Explore major events in world history",
                    category: "history",
                    difficulty: .medium,
                    questionCount: 15,
                    estimatedTime: 10
                ),
                Quiz(
                    id: "3",
                    title: "Advanced Mathematics",
                    description: "Complex mathematical problems and theories",
                    category: "math",
                    difficulty: .hard,
                    questionCount: 20,
                    estimatedTime: 15
                ),
                Quiz(
                    id: "4",
                    title: "Sports Trivia",
                    description: "Test your knowledge of sports and athletes",
                    category: "sports",
                    difficulty: .easy,
                    questionCount: 12,
                    estimatedTime: 8
                )
            ]
            
            isLoading = false
        }
    }
    
    func selectCategory(_ categoryId: String?) {
        selectedCategory = categoryId
    }
    
    var filteredQuizzes: [Quiz] {
        guard let selectedCategory = selectedCategory,
              selectedCategory != "all" else {
            return quizzes
        }
        return quizzes.filter { $0.category == selectedCategory }
    }
    
    func startQuiz(_ quiz: Quiz) {
        // Navigate to quiz detail/start screen
        // This would be handled by the coordinator in a real implementation
        print("Starting quiz: \(quiz.title)")
    }
}

