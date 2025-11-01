//
//  AuthenticationCoordinator.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import UIKit
import SwiftUI

protocol AuthenticationCoordinatorDelegate: AnyObject {
    func authenticationDidComplete()
}

class AuthenticationCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    weak var delegate: AuthenticationCoordinatorDelegate?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let viewModel = AuthenticationViewModel(coordinator: self)
        let view = AuthenticationView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: view)
        
        navigationController.setViewControllers([hostingController], animated: false)
    }
    
    func didCompleteAuthentication() {
        delegate?.authenticationDidComplete()
    }
}

