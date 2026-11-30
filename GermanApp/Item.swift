//
//  Item.swift
//  GermanApp
//
//  Created by Sujin on 30/11/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
