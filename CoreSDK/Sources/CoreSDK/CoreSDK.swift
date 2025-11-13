// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import Combine
import Adapty

import StoreKit


import Foundation
import Adapty
import AmplitudeSwift

public final class CoreSDK {

    public struct Config {
        public let adaptyKey: String
        public let amplitudeKey: String
        public let isDebug: Bool

        public init(
            adaptyKey: String,
            amplitudeKey: String,
            isDebug: Bool = false
        ) {
            self.adaptyKey = adaptyKey
            self.amplitudeKey = amplitudeKey
            self.isDebug = isDebug
        }
    }

    /// Инстанс Amplitude, чтобы дальше логать события.
    public let amplitude: Amplitude

    // MARK: - Init

    public init(config: Config) {
        // --- Amplitude ---
        let amplitudeConfig = Configuration(
            apiKey: config.amplitudeKey
            // при желании сюда же можно докинуть serverZone, autocapture и т.п.
        )
        self.amplitude = Amplitude(configuration: amplitudeConfig)

        // --- Adapty ---
        let adaptyBuilder = AdaptyConfiguration
            .builder(withAPIKey: config.adaptyKey)
            .with(logLevel: config.isDebug ? .verbose : .error)

        let adaptyConfig = adaptyBuilder.build()

        // Активация асинхронно, чтобы не блокировать init
        Task {
            do {
                try await Adapty.activate(with: adaptyConfig)
            } catch {
                #if DEBUG
                print("Adapty activation failed: \(error)")
                #endif
            }
        }
    }

    public convenience init(
        adaptyKey: String,
        amplitudeKey: String,
        isDebug: Bool = false
    ) {
        self.init(config: .init(
            adaptyKey: adaptyKey,
            amplitudeKey: amplitudeKey,
            isDebug: isDebug
        ))
    }
}
