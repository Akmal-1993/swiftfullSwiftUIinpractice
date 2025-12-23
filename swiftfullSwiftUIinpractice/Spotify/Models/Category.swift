//
//  Category.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 23/12/25.
//

import Foundation

enum Category: String, CaseIterable, Identifiable {
    var id: String { rawValue }
    case all, music, podcasts, audiobooks
}
