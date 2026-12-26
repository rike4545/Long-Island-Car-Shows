import GoogleMobileAds
import SwiftUI
import Combine
import UIKit

enum NativeAdPlacement {
    case eventFeed, favorites, eventDetails
    var label: String { "Sponsored" }
    var adUnitID: String {
        #if DEBUG
        "ca-app-pub-3940256099942544/3986624511"
        #else
        "ca-app-pub-9917450718827221/1217903738"
        #endif
    }
}

struct NativeAdCard: View {
    let placement: NativeAdPlacement
    @StateObject private var loader = NativeAdLoaderCoordinator()
    @ObservedObject private var consent = AdConsentManager.shared
    var body: some View {
        Group {
            if let nativeAd = loader.nativeAd {
                VStack(alignment: .leading, spacing: 8) {
                    Label(placement.label.uppercased(), systemImage: "megaphone.fill")
                        .font(.caption2.weight(.bold)).tracking(1).foregroundStyle(.secondary)
                    NativeAdContentView(nativeAd: nativeAd).frame(minHeight: 108)
                }
                .padding(12).frame(maxWidth: .infinity, alignment: .leading)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(.secondary.opacity(0.2), lineWidth: 1))
                .accessibilityElement(children: .contain)
            }
        }
        .onAppear {
            if consent.canRequestAds { loader.loadIfNeeded(adUnitID: placement.adUnitID) }
        }
        .onChange(of: consent.canRequestAds) { _, canRequestAds in
            if canRequestAds { loader.loadIfNeeded(adUnitID: placement.adUnitID) }
        }
    }
}

@MainActor
private final class NativeAdLoaderCoordinator: NSObject, ObservableObject, NativeAdLoaderDelegate {
    @Published private(set) var nativeAd: NativeAd?
    private var adLoader: AdLoader?
    private var hasRequested = false

    func loadIfNeeded(adUnitID: String) {
        guard !hasRequested else { return }
        guard let root = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene })
            .flatMap({ $0.windows }).first(where: \.isKeyWindow)?.rootViewController else { return }
        hasRequested = true
        let loader = AdLoader(adUnitID: adUnitID, rootViewController: root, adTypes: [.native], options: nil)
        loader.delegate = self
        adLoader = loader
        loader.load(Request())
    }

    func adLoader(_ adLoader: AdLoader, didReceive nativeAd: NativeAd) {
        nativeAd.delegate = self
        self.nativeAd = nativeAd
    }
    func adLoader(_ adLoader: AdLoader, didFailToReceiveAdWithError error: Error) { nativeAd = nil }
}
extension NativeAdLoaderCoordinator: NativeAdDelegate {}

private struct NativeAdContentView: UIViewRepresentable {
    let nativeAd: NativeAd
    func makeUIView(context: Context) -> NativeAdView {
        let view = NativeAdView()
        view.backgroundColor = .clear
        let icon = UIImageView()
        icon.contentMode = .scaleAspectFit
        icon.clipsToBounds = true
        icon.layer.cornerRadius = 9
        let headline = UILabel()
        headline.font = .preferredFont(forTextStyle: .headline)
        headline.numberOfLines = 2
        headline.adjustsFontForContentSizeCategory = true
        let body = UILabel()
        body.font = .preferredFont(forTextStyle: .subheadline)
        body.numberOfLines = 3
        body.textColor = .secondaryLabel
        body.adjustsFontForContentSizeCategory = true
        let cta = UIButton(type: .system)
        var ctaConfiguration = UIButton.Configuration.plain()
        ctaConfiguration.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12)
        ctaConfiguration.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .preferredFont(forTextStyle: .subheadline)
            return outgoing
        }
        cta.configuration = ctaConfiguration
        cta.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.14)
        cta.layer.cornerRadius = 9
        cta.isUserInteractionEnabled = false
        [icon, headline, body, cta].forEach { $0.translatesAutoresizingMaskIntoConstraints = false; view.addSubview($0) }
        NSLayoutConstraint.activate([
            icon.leadingAnchor.constraint(equalTo: view.leadingAnchor), icon.topAnchor.constraint(equalTo: view.topAnchor),
            icon.widthAnchor.constraint(equalToConstant: 56), icon.heightAnchor.constraint(equalToConstant: 56),
            headline.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 10),
            headline.trailingAnchor.constraint(equalTo: view.trailingAnchor), headline.topAnchor.constraint(equalTo: view.topAnchor),
            body.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 10),
            body.trailingAnchor.constraint(equalTo: view.trailingAnchor), body.topAnchor.constraint(equalTo: headline.bottomAnchor, constant: 4),
            cta.leadingAnchor.constraint(equalTo: icon.trailingAnchor, constant: 10),
            cta.topAnchor.constraint(equalTo: body.bottomAnchor, constant: 8), cta.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            cta.heightAnchor.constraint(greaterThanOrEqualToConstant: 34), icon.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor)
        ])
        view.iconView = icon; view.headlineView = headline; view.bodyView = body; view.callToActionView = cta
        return view
    }
    func updateUIView(_ view: NativeAdView, context: Context) {
        (view.headlineView as? UILabel)?.text = nativeAd.headline
        (view.bodyView as? UILabel)?.text = nativeAd.body
        (view.bodyView as? UILabel)?.isHidden = nativeAd.body == nil
        (view.iconView as? UIImageView)?.image = nativeAd.icon?.image
        (view.iconView as? UIImageView)?.isHidden = nativeAd.icon == nil
        (view.callToActionView as? UIButton)?.configuration?.title = nativeAd.callToAction
        (view.callToActionView as? UIButton)?.isHidden = nativeAd.callToAction == nil
        view.nativeAd = nativeAd
    }
}

/// Developer house promotion, separate from paid AdMob inventory and impressions.
struct DeveloperPlacementCard: View {
    @Environment(\.openURL) private var openURL
    var body: some View {
        Button {
            if let url = URL(string: "https://rb98.xyz") { openURL(url) }
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "hammer.fill").font(.title3.weight(.bold))
                    .foregroundStyle(Color(red: 0.86, green: 0.68, blue: 0.28))
                    .frame(width: 42, height: 42)
                    .background(Color.black.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 5) {
                    Text("FROM THE DEVELOPER").font(.caption2.weight(.heavy)).tracking(1.1).foregroundStyle(.secondary)
                    Text("More independent apps").font(.headline.weight(.bold)).foregroundStyle(.primary)
                    Text("Discover other useful apps built by an independent Long Island developer.")
                        .font(.footnote).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
                    Label("Explore RB98", systemImage: "arrow.up.right").font(.subheadline.weight(.semibold))
                        .foregroundStyle(Color(red: 0.16, green: 0.40, blue: 0.29)).padding(.top, 2)
                }
                Spacer(minLength: 0)
            }.padding(14).frame(maxWidth: .infinity, alignment: .leading)
                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(.secondary.opacity(0.2), lineWidth: 1))
                .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }.buttonStyle(.plain).accessibilityHint("Opens the developer's app portfolio")
    }
}
