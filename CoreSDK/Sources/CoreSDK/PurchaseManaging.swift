//
//  PurchaseManaging.swift
//  CoreSDK
//
//  Created by Mikhail Yarashevich on 14/11/2025.
//

import Foundation
import Adapty

public protocol PurchaseManaging: AnyObject, ObservableObject {

    
    var hasPremium: Bool { get }
    var loading: Bool { get }
    var restoring: Bool { get }
    var loaded: Bool { get }
    var paywall: PaywallData? { get }
    var paywallState: PaywallSetup { get }

    @MainActor func checkPurchases() async
    func requestReview()

    @MainActor func subscribe(product: AdaptyPaywallProduct) async

    func buyLifetime(product: AdaptyPaywallProduct) async

    @MainActor func loadInfo() async
    @MainActor func restore() async

    func convert(localizedPrice: String,
                 to period: PricePeriod) -> String?

    func convertToWeekly(localizedPrice: String,
                         to period: PricePeriod) -> String?

    @MainActor func loadRemoteConfig(isDebug: Bool) async
}
