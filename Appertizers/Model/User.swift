//
//  User.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 15/6/25.
//

import Foundation

struct User: Codable {
    var firstName = ""
    var lastName = ""
    var email = ""
    var birthDate = Date()
    var extraNapkins = false
    var frequentRefills = false
}
