//
//  Coordinator.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import UIKit

/// Base protocol for all coordinators
protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }
    
    func start()
}

extension Coordinator {
    /// Removes a child coordinator from the childCoordinators array
    func childDidFinish(_ child: Coordinator?) {
        for (index, coordinator) in childCoordinators.enumerated() {
            if coordinator === child {
                childCoordinators.remove(at: index)
                break
            }
        }
    }
}

