//
//  KeychainManager.swift
//  CoreSDK
//
//  Created by Mikhail Yarashevich on 14/11/2025.
//


import Foundation
import KeychainAccess

public final class KeychainManager: ObservableObject {

    public enum Constants {
        public static var key: String = "subscriptionExpires"
        public static var lifetime: String = "lifetime"
    }

    private let keychain: Keychain

    public init(service: String) {
        self.keychain = Keychain(service: service)
    }

    public func setupPaidService(expiration: Date) {
        let info = PurchaseState(expires: expiration)
        if let data = try? JSONEncoder().encode(info) {
            keychain[data: Constants.key] = data
        }
    }

    public func checkExpiration() -> PurchaseState? {
        if let data = keychain[data: Constants.key] {
            return try? JSONDecoder().decode(PurchaseState.self, from: data)
        }
        return nil
    }

    public func deleteExpirationDate() {
        try? keychain.remove(Constants.key)
    }

    public func lifetimePurchased() {
        try? keychain.set("true", key: Constants.lifetime)
    }

    public func getLifetimeState() -> Bool {
        keychain[Constants.lifetime] == "true"
    }
}

