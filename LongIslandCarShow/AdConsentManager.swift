import AppTrackingTransparency
import GoogleMobileAds
import SwiftUI
import Combine
import UserMessagingPlatform

/// Updates UMP consent at launch and gates paid ad requests on the current consent state.
@MainActor
final class AdConsentManager: ObservableObject {
    static let shared = AdConsentManager()

    @Published private(set) var canRequestAds = false
    @Published private(set) var privacyOptionsRequired = false
    /// True once consent allows ads and the SDK has started, or has had 4 seconds to.
    @Published private(set) var adsReady = false

    private var consentUpdateStarted = false
    private var adsSDKStarted = false

    private init() {}

    func updateConsent() async {
        guard !consentUpdateStarted else { return }
        consentUpdateStarted = true

        do {
            try await ConsentInformation.shared.requestConsentInfoUpdate(with: RequestParameters())
            privacyOptionsRequired = ConsentInformation.shared.privacyOptionsRequirementStatus == .required
            try await ConsentForm.loadAndPresentIfRequired(from: nil)
        } catch {
            // On network/form errors, honor only the consent state reported by UMP.
        }

        privacyOptionsRequired = ConsentInformation.shared.privacyOptionsRequirementStatus == .required
        canRequestAds = ConsentInformation.shared.canRequestAds
        await startAdsSDKIfAllowed()
    }

    private func startAdsSDKIfAllowed() async {
        guard canRequestAds else {
            adsReady = false
            NativeAdStore.shared.accessChanged()
            return
        }
        if ATTrackingManager.trackingAuthorizationStatus == .notDetermined {
            _ = await ATTrackingManager.requestTrackingAuthorization()
        }
        guard !adsSDKStarted else {
            allowAds()
            return
        }
        adsSDKStarted = true
        // Launch awaits consent before loading events, so don't make it wait for ad adapters too.
        Task {
            await MobileAds.shared.start()
            allowAds()
        }
        Task {
            try? await Task.sleep(for: .seconds(4))
            allowAds()
        }
    }

    /// Opens ads up once, and loads the first native ad before a screen needs it.
    private func allowAds() {
        guard canRequestAds, !adsReady else { return }
        adsReady = true
        NativeAdStore.shared.preload()
    }

    func presentPrivacyOptions() async {
        guard privacyOptionsRequired else { return }
        do {
            try await ConsentForm.presentPrivacyOptionsForm(from: nil)
        } catch {
            // Keep the app usable if the provider's privacy form is temporarily unavailable.
        }
        privacyOptionsRequired = ConsentInformation.shared.privacyOptionsRequirementStatus == .required
        canRequestAds = ConsentInformation.shared.canRequestAds
        await startAdsSDKIfAllowed()
    }
}
