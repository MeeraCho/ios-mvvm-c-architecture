//
//  QuizHomeCoordinator.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import UIKit
import SwiftUI

class QuizHomeCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = QuizHomeViewModel(coordinator: self)
        let view = QuizHomeView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: view)
        
        navigationController.setViewControllers([hostingController], animated: true)
    }
}

