//
//  MessageTemplates.swift
//  Birthday
//
//  Created by Archit Lakhani on 11/12/25.
//

import Foundation

enum MessageTone: String, CaseIterable, Identifiable {
    case formal, casual, funny, romantic
    var id: String { rawValue }

    var displayName: String { rawValue.capitalized }

    var systemImage: String {
        switch self {
        case .formal: return "text.book.closed.fill"
        case .casual: return "bubble.left.fill"
        case .funny: return "face.smiling.fill"
        case .romantic: return "heart.fill"
        }
    }
}


struct MessageTemplates {
    static func make(tone: MessageTone?, name: String, age: Int?) -> String {
        guard let tone else {
            return "Happy birthday, \(name)! Hope you have a wonderful day."
        }
        return make(tone: tone, name: name, age: age)
    }

    static func make(tone: MessageTone, name: String, age: Int?) -> String {
        switch tone {
        case .formal:
            return "Happy birthday, \(name). Wishing you a wonderful year ahead."
        case .casual:
            if let age {
                return "Happy birthday, \(name)! You're now \(age). Hope it's a great one 🎉"
            } else {
                return "Happy birthday, \(name)! Hope it's a great one 🎉"
            }
        case .funny:
            if let age {
                return "HBD \(name)! Another lap around the sun — level \(age) unlocked 🥳"
            }
            return "HBD \(name)! Another lap around the sun — go celebrate 🥳"
        case .romantic:
            return "Happy birthday, \(name) ❤️ So grateful for you—hope today is perfect."
        }
    }
}
