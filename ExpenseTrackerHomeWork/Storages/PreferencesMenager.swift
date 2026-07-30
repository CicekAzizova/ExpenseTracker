//
//  PreferencesMenager.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//
import Foundation

final class PreferencesMenager {
    
    static let shared = PreferencesMenager()
     
    private let defaults = UserDefaults.standard
    private enum Key {
        static let isDarkModeEnabled = "isDarkModeEnabled"
    }
    private init() {}
    
    var isDarkModeEnabled: Bool {
        get {
            defaults.bool(forKey: Key.isDarkModeEnabled)
        }set {
            defaults.set(newValue, forKey: Key.isDarkModeEnabled)
        }
    }
}
