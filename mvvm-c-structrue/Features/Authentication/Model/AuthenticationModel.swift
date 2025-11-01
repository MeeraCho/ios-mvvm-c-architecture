//
//  AuthenticationModel.swift
//  mvvm-c-structrue
//
//  Created by Mira Cho on 2025-10-31.
//

import Foundation

struct User {
    let id: String
    let email: String
    let name: String?
}

struct LoginCredentials {
    let email: String
    let password: String
}

