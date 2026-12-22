import FirebaseAnalytics
import FirebaseCore

/// Reports deal views, taps and code copies to Google Analytics.
///
/// These are Google's recommended promotion events, so they fill the built-in
/// promotion dimensions and need no custom dimensions in the Analytics console.
/// Nothing is sent when Firebase is off (see `FirebaseBootstrap`).
enum DealAnalytics {
    enum Placement: String {
        case eventsList = "events_list"
        case dealsScreen = "deals_screen"
    }

    /// Views already reported since launch, so scrolling back and forth past a
    /// card counts once.
    private static var reportedViews: Set<String> = []

    static func logView(of offer: PartnerOffer, in placement: Placement) {
        guard reportedViews.insert("\(placement.rawValue)/\(offer.id)").inserted else { return }
        log(AnalyticsEventViewPromotion, promotionParameters(for: offer, in: placement))
    }

    static func logTap(on offer: PartnerOffer, in placement: Placement) {
        log(AnalyticsEventSelectPromotion, promotionParameters(for: offer, in: placement))
    }

    static func logCodeCopy(for offer: PartnerOffer) {
        log(AnalyticsEventSelectContent, [
            AnalyticsParameterContentType: "deal_code",
            AnalyticsParameterItemID: offer.id
        ])
    }

    private static func promotionParameters(for offer: PartnerOffer, in placement: Placement) -> [String: Any] {
        [
            AnalyticsParameterPromotionID: offer.id,
            AnalyticsParameterPromotionName: offer.title,
            AnalyticsParameterCreativeSlot: placement.rawValue,
            AnalyticsParameterItems: [
                [
                    AnalyticsParameterItemID: offer.id,
                    AnalyticsParameterItemName: offer.title
                ]
            ]
        ]
    }

    private static func log(_ name: String, _ parameters: [String: Any]) {
        guard FirebaseApp.app() != nil else { return }
        Analytics.logEvent(name, parameters: parameters)
    }
}
