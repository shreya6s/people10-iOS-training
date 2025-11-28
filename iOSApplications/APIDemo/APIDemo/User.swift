//
//  User.swift
//  APIDemo
//
//  Created by Shreya Sunil on 13/11/25.
//

import Foundation

struct User: Codable {
    let id: Int
    let name: String
    let username: String
    let email: String
}

//TODO: Check coding keys - to match model and json response variable naming convention
