// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import Combine
import ApphudSDK

import StoreKit
import AmplitudeSwift

public final class CoreSDK: ObservableObject {

    public struct Config {
        public let apphudKey: String
        public let amplitudeKey: String
        public let isDebug: Bool

        public init(
            apphudKey: String,
            amplitudeKey: String,
            isDebug: Bool = false
        ) {
            self.apphudKey = apphudKey
            self.amplitudeKey = amplitudeKey
            self.isDebug = isDebug
        }
    }

    /// Инстанс Amplitude, чтобы дальше логать события.
    public let analytics: AnalyticsManager

    // MARK: - Init

    public init(config: Config) {
        // --- Amplitude ---
        let amplitudeConfig = Configuration(
            apiKey: config.amplitudeKey,
            serverUrl: "https://api.eu.amplitude.com/2/httpapi"
        )
        let amplitude = Amplitude(configuration: amplitudeConfig)
        self.analytics = AnalyticsManager(amplitude: amplitude)

        // Активация асинхронно, чтобы не блокировать init
        Task {
            await Apphud.start(apiKey: config.apphudKey)
        }
    }

    public convenience init(
        apphudKey: String,
        amplitudeKey: String,
        isDebug: Bool = false
    ) {
        self.init(config: .init(
            apphudKey: apphudKey,
            amplitudeKey: amplitudeKey,
            isDebug: isDebug
        ))
    }
}

import AmplitudeSwift

final public class AnalyticsManager: ObservableObject {
    let amplitude: Amplitude
    
    public init(amplitude: Amplitude) {
        self.amplitude = amplitude
    }
    
    public func sendEvent(_ type: String, data: [String: Any]) {
        let event = BaseEvent(eventType: type, eventProperties: data)
        amplitude.track(event: event)
    }
}
