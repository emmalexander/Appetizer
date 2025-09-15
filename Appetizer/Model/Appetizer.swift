//
//  Appetizer.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import Foundation

struct Appetizer: Decodable, Identifiable {
    let id: Int
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let protein: Int
    let carbs: Int
    let calories: Int
}

struct AppetizerResponse: Decodable {
    let request: [Appetizer]
}

struct MockData {
    static let sampleAppetizer: Appetizer = Appetizer(
        id: 0001,
        name: "Chicken",
        description: "This is the description of the chicken. It is a very tasty chicken.",
        price: 8.99,
        imageURL: "asian-flank-steak",
        protein: 10,
        carbs: 10,
        calories: 10)
    
    static let listOfAppetizers: [Appetizer] = [sampleAppetizer, sampleAppetizer, sampleAppetizer, sampleAppetizer]
    
    static let sampleAppetizerOne: Appetizer = Appetizer(
        id: 0001,
        name: "Chicken One",
        description: "This is the description of the chicken. It is a very tasty chicken.",
        price: 8.99,
        imageURL: "asian-flank-steak",
        protein: 10,
        carbs: 10,
        calories: 10)
    
    static let sampleAppetizerTwo: Appetizer = Appetizer(
        id: 0002,
        name: "Chicken Two",
        description: "This is the description of the chicken. It is a very tasty chicken.",
        price: 8.99,
        imageURL: "asian-flank-steak",
        protein: 10,
        carbs: 10,
        calories: 10)
    
    static let sampleAppetizerThree: Appetizer = Appetizer(
        id: 0003,
        name: "Chicken Three",
        description: "This is the description of the chicken. It is a very tasty chicken.",
        price: 8.99,
        imageURL: "asian-flank-steak",
        protein: 10,
        carbs: 10,
        calories: 10)
    
    static let orderItems = [sampleAppetizerOne, sampleAppetizerTwo, sampleAppetizerThree]
}
