//
//  FirebaseAuthError.swift
//  TaskManagerApp
//
//  Created by Shreya Sunil on 30/11/25.
//

import Foundation
import FirebaseAuth

enum FirebaseAuthError: String {
    case invalidEmail = "Invalid email address"
    case emailAlreadyInUse = "Email already in use"
    case wrongPassword = "Incorrect password"
    case userNotFound = "Account not found"
    case weakPassword = "Password is too weak"
    case networkError = "Network error. Try again."
    case unknown = "Incorrect email/password. Please try again."
}

func mapFirebaseError(_ error: Error) -> FirebaseAuthError {
    let nsError = error as NSError
    // Try to convert the NSError.code into an AuthErrorCode
    if let authCode = AuthErrorCode(rawValue: nsError.code) {
        switch authCode {
        case .invalidEmail:
            return .invalidEmail
        case .emailAlreadyInUse:
            return .emailAlreadyInUse
        case .weakPassword:
            return .weakPassword
        case .wrongPassword:
            return .wrongPassword
        case .userNotFound:
            return .userNotFound
        case .networkError:
            return .networkError
        default:
            return .unknown
        }
    } else {

        print("Unmapped Firebase error code:", nsError.code, "userInfo:", nsError.userInfo)
        return .unknown
    }
}

