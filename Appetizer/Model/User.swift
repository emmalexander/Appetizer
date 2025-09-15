//
//  User.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 20/11/2024.
//

import Foundation

struct User: Codable {
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var birthday: Date = Date()
    var extraNapkins: Bool = false
    var frequentRefills: Bool = false
}
