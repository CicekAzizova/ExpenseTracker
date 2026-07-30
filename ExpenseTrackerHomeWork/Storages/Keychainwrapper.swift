//
//  Keychainwrapper.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//
import Foundation
final class Keychainwrapper {
    
    private enum Keys {
        static let authToken = "authToken"
        static let username = "username"
        static let password = "password"
        
    }
    private let service: KeychainService
    
    init(service: KeychainService = KeychainService()){
        self.service = service
    }
    
    func saveToken(_token: String) throws {
        guard let data = _token.data(using: .utf8) else { throw KeychainServiceError.invalidData }
        try service.save(data, for: Keys.authToken)
    }
    
    func saveUserInfo(username: String, password: String) throws {
        guard let usernameData = username.data(using: .utf8),
              let passworddata = password.data(using: .utf8) else { throw KeychainServiceError.invalidData }
                try service.save(usernameData, for: Keys.username)
                try service.save(passworddata, for: Keys.password)
        
    }
    
    func readToken() throws -> String? {
        guard let data = try service.read(for: Keys.authToken) else { throw KeychainServiceError.invalidData }
        guard let token = String(data: data, encoding: .utf8) else { throw KeychainServiceError.invalidData }
        return token
        
    }
    
    func readUserInfo() throws -> (username: String, password: String)? {
        guard let usernameData = try service.read(for: Keys.username),
              let passwordData = try service.read(for: Keys.password) else { return nil }
        guard let username = String(data: usernameData, encoding: .utf8),
              let password = String(data: passwordData, encoding: .utf8) else { throw KeychainServiceError.invalidData }
        
        return (username,password)
    }
    
    func deleteToken()  throws {
       try service.delete(for: Keys.authToken)
    }
    
    func deleteUserInfo() throws {
        try service.delete(for: Keys.username)
        try service.delete(for: Keys.password)

    }
}
