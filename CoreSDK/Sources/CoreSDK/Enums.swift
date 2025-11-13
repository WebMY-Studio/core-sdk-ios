//
//  PaywallSetup.swift
//  CoreSDK
//
//  Created by Mikhail Yarashevich on 14/11/2025.
//

import Foundation
import Adapty

public enum PaywallSetup: Int {
    case enabled  = 0
    case disabled = 1
    case undefined = 2
}

public struct PurchaseState: Codable {
    public let expires: Date
}

public enum PricePeriod {
    case week
    case month
    case year
    case lifetime
}

public struct PaywallData: Identifiable {
    
    public var weeklyProduct: AdaptyPaywallProduct?
    public var monthlyProduct: AdaptyPaywallProduct?
    public var annualProduct: AdaptyPaywallProduct

    public let id: UUID = UUID()
}
