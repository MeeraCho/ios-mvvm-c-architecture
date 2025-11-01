//
//  SubscriptionCoordinator.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import UIKit
import SwiftUI

protocol SubscriptionCoordinatorDelegate: AnyObject {
    func subscriptionDidComplete()
}

class SubscriptionCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    weak var delegate: SubscriptionCoordinatorDelegate?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = SubscriptionViewModel(coordinator: self)
        let view = SubscriptionView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: view)
        
        navigationController.setViewControllers([hostingController], animated: true)
    }
    
    func didCompleteSubscription() {
        delegate?.subscriptionDidComplete()
    }
}

