//
//  QuizHomeView.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import SwiftUI

struct QuizHomeView: View {
    @ObservedObject var viewModel: QuizHomeViewModel
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(viewModel.categories, id: \.id) { category in
                            CategoryChip(
                                category: category,
                                isSelected: viewModel.selectedCategory == category.id || 
                                           (viewModel.selectedCategory == nil && category.id == "all")
                            ) {
                                viewModel.selectCategory(category.id == "all" ? nil : category.id)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
                .background(Color(.systemGray6))
                
                // Quiz list
                if viewModel.isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.filteredQuizzes, id: \.id) { quiz in
                                QuizCard(quiz: quiz) {
                                    viewModel.startQuiz(quiz)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                }
            }
            .navigationTitle("Quiz Home")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct CategoryChip: View {
    let category: QuizCategory
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 6) {
                Image(systemName: category.icon)
                    .font(.caption)
                Text(category.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? Color.blue : Color(.systemGray5))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct QuizCard: View {
    let quiz: Quiz
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(quiz.category.capitalized)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(8)
                    
                    Spacer()
                    
                    Text(quiz.difficulty.displayName)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(colorForDifficulty(quiz.difficulty).opacity(0.2))
                        .foregroundColor(colorForDifficulty(quiz.difficulty))
                        .cornerRadius(8)
                }
                
                Text(quiz.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(quiz.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack {
                    Label("\(quiz.questionCount) questions", systemImage: "questionmark.circle")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Label("\(quiz.estimatedTime) min", systemImage: "clock")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func colorForDifficulty(_ difficulty: Difficulty) -> Color {
        switch difficulty {
        case .easy:
            return .green
        case .medium:
            return .orange
        case .hard:
            return .red
        }
    }
}

#Preview {
    QuizHomeView(viewModel: QuizHomeViewModel(coordinator: QuizHomeCoordinator(navigationController: UINavigationController())))
}

