//
//  User.swift
//  SwiftConcurrencyPlaybook
//
//  Created by Prit Kothadiya on 19/07/26.
//

import Foundation

struct User: Codable, Identifiable {

    let id: Int
    let name: String
    let username: String
    let email: String

}
