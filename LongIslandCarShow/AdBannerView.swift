import GoogleMobileAds
import SwiftUI

/// The app's banner: Google's fixed 320x50, pinned above the tab bar on Events.
/// It takes no space until an ad has loaded.
struct AdBannerView: View {
    #if DEBUG
    static let adUnitID = "ca-app-pub-3940256099942544/2934735716"
    #else
    static let adUnitID = "ca-app-pub-9917450718827221/5845185475"
    #endif

    @ObservedObject private var consent = AdConsentManager.shared
    @State private var isLoaded = false

    var body: some View {
        if consent.adsReady {
            VStack(spacing: 4) {
                if isLoaded {
                    Text("Advertisement")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                BannerRepresentable(isLoaded: $isLoaded)
                    .frame(width: AdSizeBanner.size.width, height: AdSizeBanner.size.height)
            }
                .frame(maxWidth: .infinity)
                // The gap keeps taps meant for a tab off the ad.
                .padding(.top, isLoaded ? 6 : 0)
                .padding(.bottom, isLoaded ? 10 : 0)
                .frame(height: isLoaded ? nil : 0)
                .clipped()
                .background(isLoaded ? Color(.systemBackground) : .clear)
                .accessibilityElement(children: .contain)
                .accessibilityLabel("Advertisement")
                .accessibilityHidden(!isLoaded)
        }
    }
}

private struct BannerRepresentable: UIViewRepresentable {
    @Binding var isLoaded: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator(isLoaded: $isLoaded)
    }

    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeBanner)
        banner.adUnitID = AdBannerView.adUnitID
        banner.delegate = context.coordinator
        banner.load(Request())
        return banner
    }

    func updateUIView(_ banner: BannerView, context: Context) {}

    static func dismantleUIView(_ banner: BannerView, coordinator: Coordinator) {
        coordinator.retryTask?.cancel()
    }

    @MainActor
    final class Coordinator: NSObject, BannerViewDelegate {
        @Binding var isLoaded: Bool
        var retryTask: Task<Void, Never>?
        private var failures = 0

        init(isLoaded: Binding<Bool>) {
            _isLoaded = isLoaded
        }

        func bannerViewDidReceiveAd(_ bannerView: BannerView) {
            failures = 0
            isLoaded = true
        }

        /// The SDK refreshes a banner that has shown an ad. One that never has
        /// must be asked again.
        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: any Error) {
            guard !isLoaded else { return }
            failures += 1
            let delay = NativeAdPolicy.retryDelay(afterFailures: failures)
            retryTask?.cancel()
            retryTask = Task { [weak bannerView] in
                try? await Task.sleep(for: .seconds(delay))
                guard !Task.isCancelled else { return }
                bannerView?.load(Request())
            }
        }
    }
}
