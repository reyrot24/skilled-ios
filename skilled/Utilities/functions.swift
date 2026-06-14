//
//  functions.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 06/06/2026.
//

import Foundation

enum DateFormat {
    case monthYear   // January 2026
    case isoDate     // 2026-01-24
    case time        // 17:34
}

func formatSupabaseDate(_ date: Date, format: DateFormat? = nil) -> String {
    switch format {
    case .monthYear:
        return date.formatted(.dateTime.month(.wide).year())
        
    case .isoDate:
        return date.formatted(Date.FormatStyle().year().month(.twoDigits).day(.twoDigits))
        
    case .time:
        return date.formatted(Date.FormatStyle().hour(.defaultDigits(amPM: .omitted)).minute(.twoDigits))
        
    case nil:
        return date.formatted(.dateTime.year().month(.twoDigits).day(.twoDigits))
    }
}

