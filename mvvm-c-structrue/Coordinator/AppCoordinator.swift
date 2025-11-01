//
//  AppCoordinator.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import UIKit
import SwiftUI

/// Main app coordinator that manages the navigation flow
class AppCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        // Start with authentication flow
        showAuthentication()
    }
    
    private func showAuthentication() {
        let authCoordinator = AuthenticationCoordinator(navigationController: navigationController)
        authCoordinator.delegate = self
        childCoordinators.append(authCoordinator)
        authCoordinator.start()
    }
}

// MARK: - AuthenticationCoordinatorDelegate
extension AppCoordinator: AuthenticationCoordinatorDelegate {
    func authenticationDidComplete() {
        // After authentication, show subscription
        childDidFinish(childCoordinators.first)
        showSubscription()
    }
}

// MARK: - SubscriptionCoordinatorDelegate
extension AppCoordinator: SubscriptionCoordinatorDelegate {
    func subscriptionDidComplete() {
        // After subscription, show quiz home
        childDidFinish(childCoordinators.first)
        showQuizHome()
    }
}

// MARK: - Navigation Methods
private extension AppCoordinator {
    func showSubscription() {
        let subscriptionCoordinator = SubscriptionCoordinator(navigationController: navigationController)
        subscriptionCoordinator.delegate = self
        childCoordinators.append(subscriptionCoordinator)
        subscriptionCoordinator.start()
    }
    
    func showQuizHome() {
        let quizHomeCoordinator = QuizHomeCoordinator(navigationController: navigationController)
        childCoordinators.append(quizHomeCoordinator)
        quizHomeCoordinator.start()
    }
}

