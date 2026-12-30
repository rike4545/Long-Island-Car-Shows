import Combine
import AVFoundation
import CoreImage.CIFilterBuiltins
import CoreLocation
import CoreText
import EventKit
import GoogleMobileAds
import ImageIO
import MapKit
import SwiftUI
import UIKit
import UserNotifications

enum AppLinks {
    static let paidSearchClickIDParameters: Set<String> = [
        "dclid",
        "fbclid",
        "gbraid",
        "gclid",
        "msclkid",
        "wbraid"
    ]

    static func affiliateURL(_ string: String) -> URL {
        guard var components = URLComponents(string: string) else {
            preconditionFailure("Invalid affiliate URL: \(string)")
        }

        components.queryItems = components.queryItems?.filter {
            !paidSearchClickIDParameters.contains($0.name.lowercased())
        }

        guard let url = components.url else {
            preconditionFailure("Invalid affiliate URL components: \(string)")
        }
        return url
    }

    static let website = URL(string: "https://www.longislandcarclubs.org/")!
    static let donate = URL(string: "https://www.longislandcarclubs.org/")!
    static let developmentSupport = URL(string: "https://linktr.ee/teslafi")!
    static let facebook = URL(string: "https://www.longislandcarclubs.org/")!
    static let instagram = URL(string: "https://www.longislandcarclubs.org/")!
    static let vanderbiltCarClubs = URL(string: "https://www.vanderbiltcupraces.com/car_clubs")!
    static let vanderbiltEvents = URL(string: "https://www.vanderbiltcupraces.com/events")!
    static let amazon = URL(string: "https://amzn.to/3OuvArV")!
    static let teslaReferral = URL(string: "https://ts.la/bryan627261")!
    static let visibleReferral = URL(string: "https://www.visible.com/get/?3SL9ZDM")!
    static let threeWLinersReferral = URL(string: "https://3wlinerscom.sjv.io/6yB3QN")!
    static let comfrtDiscount = affiliateURL("https://comfrt.com/KLAIRE10")
    static let upsideReferral = URL(string: "https://upside.app.link/GBNRJ")!
    static let gasBuddy = URL(string: "https://www.gasbuddy.com/")!
    static let upsideCode = "GBNRJ"
    static let blsAutomotiveIndustry = URL(string: "https://www.bls.gov/iag/tgs/iagauto.htm")!
    static let nhtsaCAFE = URL(string: "https://www.nhtsa.gov/fuel-economy")!
    static let nhtsaCAFEPIC = URL(string: "https://www.nhtsa.gov/corporate-average-fuel-economy/cafe-public-information-center")!
    static let ftcRightToRepair = URL(string: "https://www.ftc.gov/news-events/news/press-releases/2022/10/ftc-approves-final-orders-right-repair-cases-against-harley-davidson-mwe-investments-weber")!
    static let nyInsuranceLaw2610 = URL(string: "https://law.justia.com/codes/new-york/isc/article-26/2610/")!
    static let nyGasSavings = URL(string: "https://dos.ny.gov/node/42786")!
    static let nyGasPriceGouging = URL(string: "https://ag.ny.gov/press-release/2021/attorney-general-james-issues-consumer-alert-against-possible-gasoline-price")!
    static let longIslandDragStripCoverage = URL(string: "https://riverheadlocal.com/2019/04/17/u-s-motorsports-association-agrees-with-local-advocates-long-island-needs-a-drag-strip/")!
    static let nyTrafficLaws = URL(string: "https://trafficsafety.ny.gov/v-t-laws")!
    static let nySpeedContestLaw = URL(string: "https://codes.findlaw.com/ny/vehicle-and-traffic-law/vat-sect-1182/")!
    static let longIslandCarClubCouncilCalendar = URL(string: "https://www.longislandcarclubs.org/_files/ugd/5a19f9_f497df0965f84ea4a6d66c019966690d.pdf")!
    static let googleCalendarEmbed = URL(string: "https://calendar.google.com/calendar/embed?src=0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399%40group.calendar.google.com&ctz=America%2FNew_York")!
    static let googleCalendarFeed = URL(string: "https://calendar.google.com/calendar/ical/0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399@group.calendar.google.com/public/basic.ics")!
    static let eventIntakeForm = URL(string: "https://docs.google.com/forms/d/e/1FAIpQLSe5iK4IcA28TKTeooyYLxqCrWiYfB_WZbex8THXH1f5SDWcGg/viewform")!
}

// MARK: — Plate Design System
// Racing Green #0C1F14 · Chrome Gold #B8A96A · Plate Cream #EDE8D8

enum AppTheme {
    // Core brand colours
    static let brandRed     = Color(red: 0.047, green: 0.122, blue: 0.078)   // Racing green #0C1F14
    static let brandRedDark = Color(red: 0.027, green: 0.078, blue: 0.047)   // Deep green   #071510
    static let brandGold    = Color(red: 0.722, green: 0.663, blue: 0.416)   // Chrome gold  #B8A96A

    // Adaptive surfaces
    static let brandRedSoft = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.040, green: 0.110, blue: 0.068, alpha: 1)
            : UIColor(red: 0.918, green: 0.937, blue: 0.922, alpha: 1)
    })
    static let brandRedSurface = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.027, green: 0.075, blue: 0.047, alpha: 1)
            : UIColor(red: 0.965, green: 0.961, blue: 0.933, alpha: 1)
    })
    static let brandRedBorder = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.200, green: 0.310, blue: 0.235, alpha: 1)
            : UIColor(red: 0.722, green: 0.663, blue: 0.416, alpha: 0.5)
    })
    static let warmPaper = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.035, green: 0.050, blue: 0.040, alpha: 1)
            : UIColor(red: 0.929, green: 0.910, blue: 0.847, alpha: 1)  // plate cream #EDE8D8
    })
    static let elevatedSurface = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.065, green: 0.090, blue: 0.073, alpha: 1)
            : .white
    })
    static let elevatedSurfaceSoft = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.078, green: 0.108, blue: 0.086, alpha: 0.96)
            : UIColor(red: 1.000, green: 0.996, blue: 0.973, alpha: 0.94)
    })
    static let calloutSurface = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.086, green: 0.125, blue: 0.098, alpha: 0.92)
            : UIColor(red: 1.000, green: 0.992, blue: 0.957, alpha: 0.88)
    })
    static let actionSurface = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.060, green: 0.108, blue: 0.078, alpha: 0.98)
            : UIColor(red: 0.957, green: 0.949, blue: 0.910, alpha: 1)
    })
    static let actionSurfaceStrong = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.082, green: 0.149, blue: 0.106, alpha: 0.98)
            : UIColor(red: 0.882, green: 0.859, blue: 0.765, alpha: 1)
    })
    static let ink = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.929, green: 0.918, blue: 0.863, alpha: 1)   // cream
            : UIColor(red: 0.047, green: 0.122, blue: 0.078, alpha: 1)   // racing green
    })

    /// Accent text and glyphs that sit on a card surface.
    ///
    /// `brandRed`/`brandRedDark` are fixed dark greens. They're right as *backgrounds*
    /// in either theme, but used as a foreground they all but vanish on dark-mode
    /// surfaces — the Share button rendered deep green on dark green at roughly 1.2:1,
    /// far under the 4.5:1 WCAG AA floor. This flips to chrome gold on dark (about
    /// 6.7:1) and stays deep green on light (about 13.6:1).
    ///
    /// Not for use over `brandGold` or white fills, which stay light in both themes —
    /// those keep `brandRedDark`.
    static let accentInk = Color(uiColor: UIColor { t in
        t.userInterfaceStyle == .dark
            ? UIColor(red: 0.722, green: 0.663, blue: 0.416, alpha: 1)   // chrome gold
            : UIColor(red: 0.027, green: 0.078, blue: 0.047, alpha: 1)   // deep green
    })

    /// Chrome surface the tab bar and pickers sit on, per theme.
    static func chromeBackground(for traits: UITraitCollection) -> UIColor {
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.075, green: 0.098, blue: 0.082, alpha: 1)
            : .white
    }

    /// The nav bar is racing green in both themes, so a dark accent would put the
    /// back button green-on-green.
    static func navigationTint(for accent: Color) -> Color {
        Color(uiColor: UIColor { traits in
            legible(UIColor(accent), on: UIColor(brandRed), in: traits)
        })
    }

    /// The accent, kept legible against the chrome behind a *selected* control.
    ///
    /// The accent is the user's brand choice, so this **adjusts** it rather than
    /// replacing it: hue and saturation are preserved and only brightness moves,
    /// far enough to clear the contrast floor. Signal Red stays red, just a red you
    /// can see. Swapping in a different colour entirely — which is what an earlier
    /// pass did — reads as the picker being broken.
    static func selectionTint(for accent: Color) -> Color {
        Color(uiColor: UIColor { traits in
            legible(UIColor(accent), on: chromeBackground(for: traits), in: traits)
        })
    }

    /// Ink for text drawn on top of `fill` — whichever of the brand's two inks reads
    /// better against it.
    static func onSelectionColor(for fill: Color) -> Color {
        Color(uiColor: UIColor { traits in
            let resolvedFill = UIColor(selectionTint(for: fill)).resolvedColor(with: traits)
            let deepGreen = UIColor(brandRedDark)
            let cream = UIColor(red: 0.929, green: 0.918, blue: 0.863, alpha: 1)

            return contrastRatio(deepGreen, resolvedFill, in: traits)
                >= contrastRatio(cream, resolvedFill, in: traits) ? deepGreen : cream
        })
    }

    /// Nudges `color` toward the readable end until it clears `minimumRatio` against
    /// `background`, holding its hue so the brand identity survives the correction.
    static func legible(
        _ color: UIColor,
        on background: UIColor,
        in traits: UITraitCollection,
        minimumRatio: CGFloat = 4.5
    ) -> UIColor {
        let resolved = color.resolvedColor(with: traits)
        let resolvedBackground = background.resolvedColor(with: traits)
        guard contrastRatio(resolved, resolvedBackground, in: traits) < minimumRatio else {
            return resolved
        }

        var hue: CGFloat = 0, saturation: CGFloat = 0, brightness: CGFloat = 0, alpha: CGFloat = 0
        guard resolved.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha) else {
            return resolved
        }

        let needsLightening = relativeLuminance(resolvedBackground) < 0.5

        for step in 1...20 {
            let delta = CGFloat(step) * 0.05
            let candidate = UIColor(
                hue: hue,
                // Easing saturation off as it brightens keeps very saturated hues
                // from clipping to a flat, neon slab.
                saturation: needsLightening ? max(0, saturation - delta * 0.3) : saturation,
                brightness: needsLightening ? min(1, brightness + delta) : max(0, brightness - delta),
                alpha: alpha
            )
            if contrastRatio(candidate, resolvedBackground, in: traits) >= minimumRatio {
                return candidate
            }
        }

        return needsLightening
            ? UIColor(red: 0.929, green: 0.918, blue: 0.863, alpha: alpha)
            : UIColor(brandRedDark)
    }

    /// WCAG 2.1 relative-luminance contrast. Dynamic colours are resolved in
    /// `traits` first, which defaults to light for the fixed brand surfaces.
    static func contrastRatio(
        _ lhs: UIColor,
        _ rhs: UIColor,
        in traits: UITraitCollection = UITraitCollection(userInterfaceStyle: .light)
    ) -> CGFloat {
        let a = relativeLuminance(lhs.resolvedColor(with: traits))
        let b = relativeLuminance(rhs.resolvedColor(with: traits))
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    private static func relativeLuminance(_ color: UIColor) -> CGFloat {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        color.getRed(&r, green: &g, blue: &b, alpha: &a)

        func linear(_ channel: CGFloat) -> CGFloat {
            channel <= 0.03928 ? channel / 12.92 : pow((channel + 0.055) / 1.055, 2.4)
        }

        return 0.2126 * linear(r) + 0.7152 * linear(g) + 0.0722 * linear(b)
    }

    static func heroGradient(for colorScheme: ColorScheme) -> LinearGradient {
        LinearGradient(
            colors: colorScheme == .dark
                ? [brandRedSurface, warmPaper, elevatedSurface]
                : [brandRedSurface, warmPaper, .white],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    static func pageGradient(for colorScheme: ColorScheme) -> LinearGradient {
        LinearGradient(
            colors: colorScheme == .dark
                ? [Color(red: 0.035, green: 0.050, blue: 0.040), Color(red: 0.020, green: 0.030, blue: 0.024)]
                : [warmPaper, Color.white],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    static func cardShadow(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? .black.opacity(0.35) : brandRed.opacity(0.14)
    }
}

struct BrandBannerView: View {
    var body: some View { EmptyView() }
}

struct ScreenIntroCard: View {
    let eyebrow: String
    let title: String
    let message: String
    let systemImage: String

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(AppTheme.brandRed)
                Image(systemName: systemImage)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(AppTheme.brandGold)
                    .accessibilityHidden(true)
            }
            .frame(width: 44, height: 44)
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(AppTheme.brandGold.opacity(0.4), lineWidth: 1)
            )

            VStack(alignment: .leading, spacing: 5) {
                Text(eyebrow.uppercased())
                    .font(.caption.weight(.bold))
                    .kerning(1.6)
                    .foregroundStyle(AppTheme.brandGold)

                Text(title)
                    .font(.title3.weight(.heavy))
                    .foregroundStyle(AppTheme.ink)
                    .fixedSize(horizontal: false, vertical: true)

                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(dynamicTypeSize.isAccessibilitySize ? 16 : 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(alignment: .leading) {
            RoundedRectangle(cornerRadius: 3)
                .fill(AppTheme.brandGold)
                .frame(width: 3)
                .padding(.vertical, 14)
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 16, y: 7)
    }
}


private enum LayoutGuide {
    static func isCompact(width: CGFloat, dynamicTypeSize: DynamicTypeSize) -> Bool {
        width < 380 || dynamicTypeSize.isAccessibilitySize
    }

    static func isNarrow(width: CGFloat) -> Bool {
        width < 350
    }

    static func horizontalPadding(for width: CGFloat) -> CGFloat {
        isNarrow(width: width) ? 12 : 16
    }

    static func cardPadding(for width: CGFloat, dynamicTypeSize: DynamicTypeSize) -> CGFloat {
        isCompact(width: width, dynamicTypeSize: dynamicTypeSize) ? 14 : 18
    }

    static func heroSpacing(for width: CGFloat, dynamicTypeSize: DynamicTypeSize) -> CGFloat {
        isCompact(width: width, dynamicTypeSize: dynamicTypeSize) ? 14 : 18
    }

    static func imageHeight(for width: CGFloat) -> CGFloat {
        width < 350 ? 144 : 180
    }

    static func galleryHeight(for width: CGFloat) -> CGFloat {
        width < 350 ? 200 : 240
    }
}

@MainActor
private enum ScreenMetrics {
    static var width: CGFloat {
        activeScreen?.bounds.width ?? 390
    }

    private static var activeScreen: UIScreen? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }?
            .screen
            ?? UIApplication.shared.connectedScenes
                .compactMap { ($0 as? UIWindowScene)?.screen }
                .first
    }
}

enum AppearanceMode: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    var preferredColorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

enum AppTextSizeMode: String, CaseIterable, Identifiable {
    case system
    case large
    case extraLarge
    case accessibility

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return "System"
        case .large: return "Large"
        case .extraLarge: return "Extra Large"
        case .accessibility: return "Accessibility"
        }
    }

    var subtitle: String {
        switch self {
        case .system:
            return "Follow the device text size."
        case .large:
            return "Use larger app text."
        case .extraLarge:
            return "Use extra-large app text."
        case .accessibility:
            return "Use the first accessibility text size."
        }
    }

    var dynamicTypeSize: DynamicTypeSize? {
        switch self {
        case .system: return nil
        case .large: return .large
        case .extraLarge: return .xxxLarge
        case .accessibility: return .accessibility1
        }
    }
}

// MARK: — Accent / tint colour presets (includes colorblind-safe options)
enum AppAccentMode: String, CaseIterable, Identifiable {
    // Brand presets
    case show       // Racing Green
    case gold       // Chrome Gold
    case blue       // Road Blue
    case green      // Cruise Green
    case red        // Signal Red
    case orange     // Sunset Orange
    case purple     // Royal Purple
    case teal       // Aqua Teal
    case pink       // Neon Pink
    case graphite   // Graphite
    case white      // White
    case black      // Black
    // Colorblind-safe
    case cbBlue     // CB Safe: Blue (safe for Deuteranopia/Protanopia)
    case cbOrange   // CB Safe: Orange
    case cbPurple   // CB Safe: Purple (Tritanopia-safe)
    // High visibility
    case highVis    // High Visibility Yellow

    var id: String { rawValue }

    var title: String {
        switch self {
        case .show:    return "Racing Green"
        case .gold:    return "Chrome Gold"
        case .blue:    return "Road Blue"
        case .green:   return "Cruise Green"
        case .red:     return "Signal Red"
        case .orange:  return "Sunset Orange"
        case .purple:  return "Royal Purple"
        case .teal:    return "Aqua Teal"
        case .pink:    return "Neon Pink"
        case .graphite:return "Graphite"
        case .white:   return "White"
        case .black:   return "Black"
        case .cbBlue:  return "CB Safe: Blue"
        case .cbOrange:return "CB Safe: Orange"
        case .cbPurple:return "CB Safe: Purple"
        case .highVis: return "High Visibility"
        }
    }

    var subtitle: String {
        switch self {
        case .show:    return "Brand default"
        case .gold:    return "Brand alternate"
        case .blue:    return "Classic road blue"
        case .green:   return "Cruise night green"
        case .red:     return "High-energy show red"
        case .orange:  return "Warm sunset orange"
        case .purple:  return "Deep custom purple"
        case .teal:    return "Bright aqua teal"
        case .pink:    return "Neon show-night pink"
        case .graphite:return "Neutral dark graphite"
        case .white:   return "Clean white accent"
        case .black:   return "Classic black accent"
        case .cbBlue:  return "Safe for red-green colorblindness"
        case .cbOrange:return "Safe for red-green colorblindness"
        case .cbPurple:return "Safe for blue-yellow colorblindness"
        case .highVis: return "Maximum contrast / WCAG AAA"
        }
    }

    var isColorblindSafe: Bool {
        switch self {
        case .cbBlue, .cbOrange, .cbPurple, .highVis: return true
        default: return false
        }
    }

    var color: Color {
        switch self {
        case .show:    return AppTheme.brandRed
        case .gold:    return AppTheme.brandGold
        case .blue:    return Color(red: 0.145, green: 0.360, blue: 0.730)
        case .green:   return Color(red: 0.100, green: 0.470, blue: 0.335)
        case .red:     return Color(red: 0.760, green: 0.105, blue: 0.140)
        case .orange:  return Color(red: 0.890, green: 0.330, blue: 0.100)
        case .purple:  return Color(red: 0.405, green: 0.205, blue: 0.700)
        case .teal:    return Color(red: 0.000, green: 0.560, blue: 0.620)
        case .pink:    return Color(red: 0.820, green: 0.140, blue: 0.470)
        case .graphite:return Color(red: 0.220, green: 0.235, blue: 0.250)
        case .white:   return .white
        case .black:   return .black
        case .cbBlue:  return Color(red: 0.000, green: 0.447, blue: 0.698)   // IBM CB Blue
        case .cbOrange:return Color(red: 0.902, green: 0.624, blue: 0.000)   // IBM CB Orange
        case .cbPurple:return Color(red: 0.494, green: 0.184, blue: 0.557)   // IBM CB Purple
        case .highVis: return Color(red: 0.949, green: 0.800, blue: 0.000)   // High-vis yellow
        }
    }

    var selectionMarkColor: Color {
        switch self {
        case .gold, .cbOrange, .highVis, .white:
            return AppTheme.brandRedDark
        default:
            return .white
        }
    }
}

// MARK: — Font selection
enum AppFontMode: String, CaseIterable, Identifiable {
    case system         // SF Pro (default)
    case rounded        // SF Pro Rounded
    case serif          // New York serif
    case monospaced     // SF Mono
    case accessible     // System with larger tracking

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system:     return "Default (SF Pro)"
        case .rounded:    return "Rounded"
        case .serif:      return "Serif (New York)"
        case .monospaced: return "Monospaced"
        case .accessible: return "Accessible"
        }
    }

    var subtitle: String {
        switch self {
        case .system:     return "Apple's standard interface font"
        case .rounded:    return "Softer, friendly letterforms"
        case .serif:      return "Classic editorial style"
        case .monospaced: return "Fixed-width, technical feel"
        case .accessible: return "Extra letter-spacing for readability"
        }
    }

    // Returns a Design to use with .fontDesign()
    var fontDesign: Font.Design {
        switch self {
        case .system:     return .default
        case .rounded:    return .rounded
        case .serif:      return .serif
        case .monospaced: return .monospaced
        case .accessible: return .default
        }
    }

    var extraTracking: CGFloat {
        self == .accessible ? 0.5 : 0
    }
}

private enum AppFontRegistry {
    static let barlowCondensedBold = "BarlowCondensed-Bold"
    static let barlowCondensedExtraBold = "BarlowCondensed-ExtraBold"
    static let barlowCondensedBlack = "BarlowCondensed-Black"

    private static let bundledFontFiles = [
        "BarlowCondensed-Black",
        "BarlowCondensed-BlackItalic",
        "BarlowCondensed-Bold",
        "BarlowCondensed-BoldItalic",
        "BarlowCondensed-ExtraBold",
        "BarlowCondensed-ExtraBoldItalic",
        "BarlowCondensed-ExtraLight",
        "BarlowCondensed-ExtraLightItalic",
        "BarlowCondensed-Italic",
        "BarlowCondensed-Light",
        "BarlowCondensed-LightItalic",
        "BarlowCondensed-Medium",
        "BarlowCondensed-MediumItalic",
        "BarlowCondensed-Regular",
        "BarlowCondensed-SemiBold",
        "BarlowCondensed-SemiBoldItalic",
        "BarlowCondensed-Thin",
        "BarlowCondensed-ThinItalic"
    ]

    static func registerFonts() {
        for fontName in bundledFontFiles {
            guard let fontURL = Bundle.main.url(forResource: fontName, withExtension: "ttf") else { continue }
            CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, nil)
        }
    }

    static func font(named fontName: String, size: CGFloat, fallbackWeight: UIFont.Weight) -> UIFont {
        UIFont(name: fontName, size: size) ?? UIFont.systemFont(ofSize: size, weight: fallbackWeight)
    }
}

// MARK: — Colorblind simulation mode (for testing / awareness)
enum ColorblindMode: String, CaseIterable, Identifiable {
    case none
    case deuteranopia   // Red-green (green deficiency) — most common
    case protanopia     // Red-green (red deficiency)
    case tritanopia     // Blue-yellow deficiency

    var id: String { rawValue }

    var title: String {
        switch self {
        case .none:         return "None"
        case .deuteranopia: return "Deuteranopia (Red-Green)"
        case .protanopia:   return "Protanopia (Red-Green)"
        case .tritanopia:   return "Tritanopia (Blue-Yellow)"
        }
    }

    var subtitle: String {
        switch self {
        case .none:         return "Standard vision"
        case .deuteranopia: return "Affects ~6% of males. Reds appear brownish."
        case .protanopia:   return "Affects ~1% of males. Reds appear very dark."
        case .tritanopia:   return "Rare. Blues appear greenish, yellows pinkish."
        }
    }
}

private extension View {
    @ViewBuilder
    func appDynamicTypeSize(_ mode: AppTextSizeMode) -> some View {
        if let dynamicTypeSize = mode.dynamicTypeSize {
            self.dynamicTypeSize(dynamicTypeSize)
        } else {
            self
        }
    }

}

enum DevicePermissionKind: String, CaseIterable, Identifiable {
    case camera
    case calendar
    case notifications

    var id: String { rawValue }

    var title: String {
        switch self {
        case .camera: return "Camera"
        case .calendar: return "Calendar"
        case .notifications: return "Notifications"
        }
    }

    var systemImage: String {
        switch self {
        case .camera: return "camera"
        case .calendar: return "calendar"
        case .notifications: return "bell.badge"
        }
    }

    var summary: String {
        switch self {
        case .camera:
            return "Attach photos when submitting or managing local car show listings."
        case .calendar:
            return "Save car show, cruise night, and swap meet dates directly to the device calendar."
        case .notifications:
            return "Allow event reminders when notification features are enabled."
        }
    }
}

enum DevicePermissionStatus: String {
    case notDetermined
    case allowed
    case denied
    case limited
    case unavailable

    var title: String {
        switch self {
        case .notDetermined: return "Not Asked"
        case .allowed: return "Allowed"
        case .denied: return "Denied"
        case .limited: return "Limited"
        case .unavailable: return "Unavailable"
        }
    }

    var tint: Color {
        switch self {
        case .allowed:
            return .green
        case .denied:
            return AppTheme.brandRed
        case .limited:
            return .orange
        case .notDetermined, .unavailable:
            return .secondary
        }
    }

    var actionTitle: String {
        switch self {
        case .notDetermined:
            return "Allow"
        case .allowed:
            return "Manage"
        case .denied, .limited:
            return "Open Settings"
        case .unavailable:
            return "View"
        }
    }
}

struct DevicePermissionState: Identifiable {
    let kind: DevicePermissionKind
    let status: DevicePermissionStatus
    let detail: String

    var id: DevicePermissionKind { kind }
}

@MainActor
final class DevicePermissionsStore: ObservableObject {
    @Published private(set) var states: [DevicePermissionKind: DevicePermissionState] = [:]

    init() {
        for kind in DevicePermissionKind.allCases {
            states[kind] = DevicePermissionState(kind: kind, status: .notDetermined, detail: kind.summary)
        }
    }

    func refresh() async {
        let cameraStatus = CameraPermissionService.authorizationStatus
        states[.camera] = DevicePermissionState(
            kind: .camera,
            status: cameraStatus.permissionStatus,
            detail: CameraPermissionService.detailText(for: cameraStatus)
        )

        let calendarStatus = EventCalendarService.authorizationStatus
        states[.calendar] = DevicePermissionState(
            kind: .calendar,
            status: calendarStatus.permissionStatus,
            detail: calendarStatus.detailText
        )

        let notificationSettings = await UNUserNotificationCenter.current().notificationSettings()
        states[.notifications] = DevicePermissionState(
            kind: .notifications,
            status: notificationSettings.authorizationStatus.permissionStatus,
            detail: notificationSettings.authorizationStatus.detailText
        )

    }

    func request(_ kind: DevicePermissionKind) async {
        switch kind {
        case .camera:
            _ = await CameraPermissionService.requestAccess()
        case .calendar:
            _ = try? await EventCalendarService.requestAccess()
        case .notifications:
            _ = try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
        }

        await refresh()
    }

    func state(for kind: DevicePermissionKind) -> DevicePermissionState {
        states[kind] ?? DevicePermissionState(kind: kind, status: .notDetermined, detail: kind.summary)
    }
}

private enum CameraPermissionService {
    static var authorizationStatus: AVAuthorizationStatus {
        AVCaptureDevice.authorizationStatus(for: .video)
    }

    static func requestAccess() async -> Bool {
        await AVCaptureDevice.requestAccess(for: .video)
    }

    static func detailText(for status: AVAuthorizationStatus) -> String {
        switch status {
        case .authorized:
            return "Camera access is enabled for event photo attachments."
        case .restricted:
            return "Camera access is restricted on this device."
        case .denied:
            return "Camera access is off. Enable it in Settings → Privacy → Camera."
        case .notDetermined:
            return "Tap Allow to attach event photos with the camera."
        @unknown default:
            return "Camera status could not be read right now."
        }
    }
}

private extension AVAuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .authorized:
            return .allowed
        case .restricted:
            return .unavailable
        case .denied:
            return .denied
        case .notDetermined:
            return .notDetermined
        @unknown default:
            return .unavailable
        }
    }
}

private extension EKAuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .authorized:
            return .allowed
        case .restricted:
            return .unavailable
        case .denied:
            return .denied
        case .notDetermined:
            return .notDetermined
        #if compiler(>=5.9)
        case .fullAccess:
            return .allowed
        case .writeOnly:
            return .limited
        #endif
        @unknown default:
            return .notDetermined
        }
    }

    var detailText: String {
        switch self {
        case .authorized:
            return "Car show dates can be saved to your Calendar."
        case .restricted:
            return "Calendar access is restricted on this device."
        case .denied:
            return "Calendar access is off. Enable it in Settings → Privacy → Calendars."
        case .notDetermined:
            return "Tap Allow to save car show dates to your calendar."
        #if compiler(>=5.9)
        case .fullAccess:
            return "Full calendar access granted."
        case .writeOnly:
            return "Write-only access. Car show dates can be saved to your calendar."
        #endif
        @unknown default:
            return "Calendar status could not be determined."
        }
    }
}

private extension UNAuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .authorized, .provisional, .ephemeral:
            return .allowed
        case .denied:
            return .denied
        case .notDetermined:
            return .notDetermined
        @unknown default:
            return .unavailable
        }
    }

    var detailText: String {
        switch self {
        case .authorized:
            return "Notifications are enabled. You'll receive event reminders."
        case .provisional:
            return "Provisional notifications enabled. Alerts appear quietly in Notification Center."
        case .ephemeral:
            return "Notifications enabled for this session only."
        case .denied:
            return "Notifications are off. Enable them in Settings → Notifications → LI Car Show."
        case .notDetermined:
            return "Tap Allow to receive reminders for upcoming car shows and cruise nights."
        @unknown default:
            return "Notification status could not be determined."
        }
    }
}

@main
struct LongIslandCarShowApp: App {
    @StateObject private var store = EventStore()
    @AppStorage("lics.appearanceMode") private var appearanceModeRaw = AppearanceMode.system.rawValue
    @AppStorage("lics.textSizeMode") private var textSizeModeRaw = AppTextSizeMode.system.rawValue
    @AppStorage("lics.accentMode") private var accentModeRaw = AppAccentMode.show.rawValue
    @AppStorage("lics.fontMode") private var fontModeRaw = AppFontMode.system.rawValue
    @AppStorage("lics.increasedContrast") private var increasedContrast = false
    @AppStorage("lics.reduceAppMotion") private var reduceAppMotion = false
    @AppStorage("lics.colorblindMode") private var colorblindModeRaw = ColorblindMode.none.rawValue
    @Environment(\.colorScheme) private var colorScheme

    init() {
        FirebaseBootstrap.configureIfAvailable()
        AppFontRegistry.registerFonts()
        // Read stored accent on launch so branding matches saved preference
        let storedAccentRaw = UserDefaults.standard.string(forKey: "lics.accentMode") ?? AppAccentMode.show.rawValue
        let storedAccent = AppAccentMode(rawValue: storedAccentRaw) ?? .show
        applyGlobalNavigationBarBranding(accentColor: storedAccent.color)
    }

    private var appearanceMode: AppearanceMode {
        AppearanceMode(rawValue: appearanceModeRaw) ?? .system
    }

    private var textSizeMode: AppTextSizeMode {
        AppTextSizeMode(rawValue: textSizeModeRaw) ?? .system
    }

    private var accentMode: AppAccentMode {
        AppAccentMode(rawValue: accentModeRaw) ?? .show
    }

    private var fontMode: AppFontMode {
        AppFontMode(rawValue: fontModeRaw) ?? .system
    }

    private var colorblindMode: ColorblindMode {
        ColorblindMode(rawValue: colorblindModeRaw) ?? .none
    }

    private var effectiveColorScheme: ColorScheme {
        appearanceMode.preferredColorScheme ?? colorScheme
    }

    // Colorblind overlay color — applied as a very subtle screen overlay
    // at 8% opacity so it shifts hue perception without destroying the UI
    func colorblindOverlayColor(_ mode: ColorblindMode) -> Color {
        switch mode {
        case .none:         return .clear
        case .deuteranopia: return Color(red: 0.6, green: 0.4, blue: 0.0).opacity(0.08)
        case .protanopia:   return Color(red: 0.0, green: 0.5, blue: 0.5).opacity(0.08)
        case .tritanopia:   return Color(red: 0.5, green: 0.0, blue: 0.5).opacity(0.08)
        }
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                RootTabView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background {
                        AppTheme.pageGradient(for: effectiveColorScheme)
                            .ignoresSafeArea()
                    }
                    .background(AppTheme.warmPaper)

                // Colorblind simulation — subtle hue overlay, non-interactive
                if colorblindMode != .none {
                    colorblindOverlayColor(colorblindMode)
                        .ignoresSafeArea()
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
            .preferredColorScheme(appearanceMode.preferredColorScheme)
            .appDynamicTypeSize(textSizeMode)
            .contrast(increasedContrast ? 1.22 : 1.0)
            .fontDesign(fontMode.fontDesign)
            .tracking(fontMode.extraTracking)
            .environmentObject(store)
            // Brightened only when the raw accent would be unreadable on the current
            // theme — the hue the user picked is always what they get.
            .tint(AppTheme.selectionTint(for: accentMode.color))
            .task {
                await AdConsentManager.shared.updateConsent()
                await store.bootstrap()
            }
            // Re-apply UIKit nav/tab bar branding whenever accent or appearance changes
            .onChange(of: accentModeRaw) { _, _ in
                applyGlobalNavigationBarBranding(accentColor: accentMode.color)
            }
            .onChange(of: appearanceModeRaw) { _, _ in
                applyGlobalNavigationBarBranding(accentColor: accentMode.color)
            }
        }
    }

}

enum EventType: String, Codable, CaseIterable, Identifiable {
    case carShow = "Car Show"
    case cruiseNight = "Cruise Night"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .carShow: return "car.fill"
        case .cruiseNight: return "moon.stars"
        }
    }
}

struct Event: Identifiable, Codable, Hashable {
    let id: UUID
    var type: EventType
    var title: String
    var date: Date
    var rainDate: Date?
    /// Organizer-stated running time, e.g. "8 AM to 4 PM". Optional so that events
    /// cached by earlier builds, which have no such key, still decode.
    var hours: String?
    var venue: String
    var address: String
    var city: String
    var state: String
    var zip: String
    var contactName: String
    var contactEmail: String
    var contactPhone: String
    var websiteURL: String
    var entryFee: String
    var showCarFee: String
    var hasVendors: Bool
    var notes: String
    var weatherSummary: String
    var weatherDetail: String?
    var latitude: Double?
    var longitude: Double?
    var photoURLs: [String]?

    /// "Parkside Dr, St James, NY 11780" — the state and ZIP form one field by US
    /// postal convention, and this string is what Maps and the geocoder receive.
    var fullAddress: String {
        let region = [state, zip]
            .filter { !$0.isEmpty }
            .joined(separator: " ")

        return [address, city, region]
            .filter { !$0.isEmpty }
            .joined(separator: ", ")
    }

    var searchBlob: String {
        [title, venue, city, state, notes, contactName]
            .joined(separator: " ")
            .lowercased()
    }

    var galleryPhotoURLs: [String] {
        photoURLs ?? []
    }

    /// Short, human-friendly proximity label for the event date
    /// (e.g. "Today", "Tomorrow", "In 5 days", "Last week").
    var relativeDayDescriptor: String {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)
        let startOfEvent = calendar.startOfDay(for: date)
        let days = calendar.dateComponents([.day], from: startOfToday, to: startOfEvent).day ?? 0

        switch days {
        case 0: return "Today"
        case 1: return "Tomorrow"
        case 2...6: return "In \(days) days"
        case 7...13: return "Next week"
        case 14...30: return "In \(days / 7) weeks"
        case let d where d > 30: return date.formatted(.dateTime.month(.wide))
        case -1: return "Yesterday"
        case (-6)...(-2): return "\(-days) days ago"
        default: return "Past event"
        }
    }

    var isUpcoming: Bool {
        Calendar.current.startOfDay(for: date) >= Calendar.current.startOfDay(for: .now)
    }

    /// Listings that don't state a start time land on midnight. Rendering that as
    /// "12:00 AM" reads as a real midnight start, so those show the date alone.
    var startsAtStatedTime: Bool {
        let time = Calendar.current.dateComponents([.hour, .minute], from: date)
        return (time.hour ?? 0) != 0 || (time.minute ?? 0) != 0
    }

    func dateDisplay(style: Date.FormatStyle.DateStyle = .complete) -> String {
        date.formatted(date: style, time: startsAtStatedTime ? .shortened : .omitted)
    }

    /// Rain dates are day-granularity on the calendar; a time would be invented.
    var rainDateDisplay: String? {
        rainDate?.formatted(date: .abbreviated, time: .omitted)
    }

    var hoursDisplay: String? {
        hours?.trimmingCharacters(in: .whitespacesAndNewlines).nilIfBlank
    }

    /// "(516) 860-9309" rather than a raw digit run. Anything that isn't a plain
    /// 10-digit US number is shown exactly as the organizer supplied it.
    var contactPhoneDisplay: String {
        let digits = contactPhone.filter(\.isNumber)
        guard digits.count == 10 else { return contactPhone }
        let area = digits.prefix(3)
        let exchange = digits.dropFirst(3).prefix(3)
        return "(\(area)) \(exchange)-\(digits.suffix(4))"
    }

    /// Fills this listing's blanks from a duplicate of the same show found in another
    /// source. The live calendar and the curated lists each know things the other
    /// doesn't — a phone number here, a rain date there — so the overlap is worth
    /// keeping rather than throwing away.
    func mergingMissingDetails(from other: Event) -> Event {
        var merged = self

        merged.rainDate = merged.rainDate ?? other.rainDate
        merged.hours = merged.hours ?? other.hours
        merged.latitude = merged.latitude ?? other.latitude
        merged.longitude = merged.longitude ?? other.longitude
        merged.weatherDetail = merged.weatherDetail ?? other.weatherDetail
        merged.hasVendors = merged.hasVendors || other.hasVendors

        for field in [
            \Event.venue, \Event.address, \Event.state, \Event.zip,
            \Event.contactName, \Event.contactEmail, \Event.contactPhone,
            \Event.entryFee, \Event.showCarFee, \Event.notes, \Event.weatherSummary
        ] {
            if merged[keyPath: field].isEmpty {
                merged[keyPath: field] = other[keyPath: field]
            }
        }

        if merged.galleryPhotoURLs.isEmpty, !other.galleryPhotoURLs.isEmpty {
            merged.photoURLs = other.photoURLs
        }

        return merged
    }
}

/// Decides when two listings are the same show.
///
/// The same event reaches the app from the live Google Calendar and from the curated
/// club lists, and the two spell the venue, street and ZIP differently — the previous
/// signature hashed all of those, so overlapping shows appeared twice in the
/// directory. Keying on the handful of fields every source agrees on collapses them.
/// Start times are compared by day: sources disagree on the hour far more often than
/// on the date.
enum EventDeduplication {
    static func signature(for event: Event) -> String {
        [
            event.type.rawValue,
            normalized(event.title),
            dayFormatter.string(from: event.date),
            normalized(event.city)
        ].joined(separator: "|")
    }

    /// Case, punctuation and "&"/"and" differences shouldn't split a match.
    static func normalized(_ value: String) -> String {
        value
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
            .replacingOccurrences(of: "&", with: "and")
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }

    private static let dayFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        formatter.timeZone = TimeZone(identifier: "America/New_York")
        return formatter
    }()
}

private struct GoogleCalendarService {
    static func fetchEvents() async throws -> [Event] {
        let (data, _) = try await URLSession.shared.data(from: AppLinks.googleCalendarFeed)
        return GoogleCalendarParser.parseEvents(from: data)
    }
}

/// The structured block the intake tooling writes at the top of every calendar
/// entry's `DESCRIPTION`:
///
///     Type: Car Show
///     Venue: Museum of American Armor
///     Location: Old Bethpage, NY
///     Rain date: Sunday, August 9, 2026
///     Contact phone: 5168609309
///
///     Open to all. Cars, music, food, trophies.
///
/// Promoting these lines into real `Event` fields is what lets the detail screen
/// show a rain date, a tappable phone number and an entry fee. Keys we don't map
/// to a field (Hours, Judging, Features, Source) stay in the notes so nothing the
/// organizer wrote is lost.
struct ICSDescriptionMetadata {
    private static let promotedKeys: Set<String> = [
        "type", "venue", "location", "rain date", "rain dates", "hours",
        "contact phone", "organizer phone", "contact email", "contact name",
        "admission", "entry fee", "show car fee", "vendors", "website/source"
    ]

    private let values: [String: String]

    /// The description with the promoted metadata lines removed.
    let notes: String

    init(description: String) {
        var values: [String: String] = [:]
        var noteLines: [String] = []

        for line in description.components(separatedBy: .newlines) {
            guard let separator = line.firstIndex(of: ":") else {
                noteLines.append(line)
                continue
            }

            let key = line[..<separator]
                .trimmingCharacters(in: .whitespaces)
                .lowercased()

            guard Self.promotedKeys.contains(key) else {
                noteLines.append(line)
                continue
            }

            let value = line[line.index(after: separator)...]
                .trimmingCharacters(in: .whitespaces)

            // First occurrence wins so a stray mention later can't clobber the header.
            if !value.isEmpty, values[key] == nil {
                values[key] = value
            }
        }

        self.values = values
        self.notes = Self.collapseBlankLines(noteLines)
    }

    subscript(key: String) -> String? {
        values[key]?.nilIfBlank
    }

    /// First non-empty value among several spellings of the same field
    /// ("Contact phone" and "Organizer phone" both appear on the calendar).
    func first(of keys: String...) -> String? {
        keys.lazy.compactMap { values[$0]?.nilIfBlank }.first
    }

    /// Stripping the header usually leaves a run of empty lines behind it.
    private static func collapseBlankLines(_ lines: [String]) -> String {
        var result: [String] = []
        for line in lines {
            let isBlank = line.trimmingCharacters(in: .whitespaces).isEmpty
            if isBlank, result.last?.isEmpty ?? true { continue }
            result.append(isBlank ? "" : line)
        }
        return result
            .joined(separator: "\n")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

/// A postal address teased out of a free-form `"venue, street, city, ST zip"` string.
///
/// The old parser assigned comma-separated segments positionally, which scrambled
/// every listing carrying a street address: `"County Fairgrounds, 77 Fairground Rd,
/// Flanders, NY"` became `city = "77 Fairground Rd"`, `state = "Flanders"`. Anchoring
/// on the state/ZIP at the *end* of the string is what makes both the 3-segment and
/// 4-segment forms land in the right fields.
struct ParsedPlace: Equatable {
    var street = ""
    var city = ""
    var state = ""
    var zip = ""

    private static let stateZip = try? NSRegularExpression(
        pattern: "^([A-Za-z]{2})\\.?(?:\\s+(\\d{5}(?:-\\d{4})?))?$"
    )
    private static let zipOnly = try? NSRegularExpression(pattern: "^\\d{5}(?:-\\d{4})?$")

    init() {}

    init(location: String, knownVenue: String? = nil) {
        var segments = location
            .split(separator: ",", omittingEmptySubsequences: true)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        guard !segments.isEmpty else { return }

        // Anchor at the tail: "NY", "NY 11780" or a bare ZIP.
        if let last = segments.last {
            if let match = Self.firstMatch(Self.stateZip, in: last) {
                state = Self.capture(1, of: match, in: last).uppercased()
                zip = Self.capture(2, of: match, in: last)
                segments.removeLast()
            } else if Self.firstMatch(Self.zipOnly, in: last) != nil {
                zip = last
                segments.removeLast()
                if let previous = segments.last, let match = Self.firstMatch(Self.stateZip, in: previous) {
                    state = Self.capture(1, of: match, in: previous).uppercased()
                    segments.removeLast()
                }
            }
        }

        if !segments.isEmpty {
            city = segments.removeLast()
        }

        // Whatever is left is venue and/or street. Drop the venue if we already know it
        // so the street doesn't end up repeating the venue name.
        if let knownVenue, let first = segments.first, Self.matches(first, knownVenue) {
            segments.removeFirst()
        }

        street = segments.joined(separator: ", ")
    }

    /// The venue name at the head of an ICS `LOCATION`, when it isn't a street address.
    static func venueCandidate(in location: String) -> String? {
        guard
            let first = location
                .split(separator: ",", omittingEmptySubsequences: true)
                .first?
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .nilIfBlank,
            first.first?.isNumber != true
        else {
            return nil
        }
        return first
    }

    private static func matches(_ lhs: String, _ rhs: String) -> Bool {
        lhs.compare(rhs, options: [.caseInsensitive, .diacriticInsensitive]) == .orderedSame
    }

    private static func firstMatch(_ regex: NSRegularExpression?, in value: String) -> NSTextCheckingResult? {
        regex?.firstMatch(in: value, options: [], range: NSRange(value.startIndex..., in: value))
    }

    private static func capture(_ index: Int, of match: NSTextCheckingResult, in value: String) -> String {
        guard
            index < match.numberOfRanges,
            let range = Range(match.range(at: index), in: value)
        else {
            return ""
        }
        return String(value[range])
    }
}

enum GoogleCalendarParser {
    private static let allDayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "America/New_York")
        formatter.dateFormat = "yyyyMMdd"
        return formatter
    }()

    private static let utcFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyyMMdd'T'HHmmss'Z'"
        return formatter
    }()

    private static let floatingFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd'T'HHmmss"
        return formatter
    }()

    /// Rain dates are written for humans: "Sunday, August 9, 2026" or "August 23, 2026".
    private static let rainDateFormatters: [DateFormatter] = ["EEEE, MMMM d, yyyy", "MMMM d, yyyy"]
        .map { format in
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US_POSIX")
            formatter.timeZone = TimeZone(identifier: "America/New_York")
            formatter.dateFormat = format
            return formatter
        }

    private static let linkDetector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)

    static func parseEvents(from data: Data) -> [Event] {
        guard
            let rawText = String(data: data, encoding: .utf8) ??
                String(data: data, encoding: .isoLatin1)
        else {
            return []
        }

        let lines = unfoldICSLines(rawText)
        var currentFields: [String: String] = [:]
        var events: [Event] = []
        var isInsideEvent = false

        for line in lines {
            if line == "BEGIN:VEVENT" {
                isInsideEvent = true
                currentFields = [:]
                continue
            }

            if line == "END:VEVENT" {
                if let event = makeEvent(from: currentFields) {
                    events.append(event)
                }
                isInsideEvent = false
                currentFields = [:]
                continue
            }

            guard isInsideEvent, let separatorIndex = line.firstIndex(of: ":") else { continue }

            let key = String(line[..<separatorIndex])
            let value = String(line[line.index(after: separatorIndex)...])
            currentFields[key] = value
        }

        return events.sorted { $0.date < $1.date }
    }

    private static func unfoldICSLines(_ text: String) -> [String] {
        text
            .replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
            .split(separator: "\n", omittingEmptySubsequences: false)
            .reduce(into: [String]()) { partialResult, line in
                let stringLine = String(line)
                if stringLine.hasPrefix(" "), !partialResult.isEmpty {
                    partialResult[partialResult.count - 1] += String(stringLine.dropFirst())
                } else {
                    partialResult.append(stringLine)
                }
            }
    }

    static func makeEvent(from fields: [String: String]) -> Event? {
        // A cancelled show is worse than a missing one — don't send anybody driving to it.
        guard (fields["STATUS"] ?? "").caseInsensitiveCompare("CANCELLED") != .orderedSame else {
            return nil
        }

        let startKey = fields.keys.first(where: { $0 == "DTSTART" || $0.hasPrefix("DTSTART;") })
        guard
            let summary = unescapedText(fields["SUMMARY"] ?? "").nilIfBlank,
            let startKey,
            let startDate = parseDate(value: fields[startKey] ?? "", key: startKey)
        else {
            return nil
        }

        let location = unescapedText(fields["LOCATION"] ?? "")
        let metadata = ICSDescriptionMetadata(description: unescapedText(fields["DESCRIPTION"] ?? ""))

        let venue = metadata["venue"]
            ?? ParsedPlace.venueCandidate(in: location)
            ?? "Long Island Car Show Event"

        // The ICS LOCATION is the richest source (venue + street + city + state + ZIP);
        // the "Location:" metadata line fills in anything it's missing.
        var place = ParsedPlace(location: location, knownVenue: venue)
        let metadataPlace = ParsedPlace(location: metadata["location"] ?? "", knownVenue: venue)
        if place.street.isEmpty { place.street = metadataPlace.street }
        if place.city.isEmpty { place.city = metadataPlace.city }
        if place.state.isEmpty { place.state = metadataPlace.state }
        if place.zip.isEmpty { place.zip = metadataPlace.zip }
        if place.state.isEmpty { place.state = "NY" }

        let notes = metadata.notes
        let url = metadata["website/source"]
            ?? fields["URL"]?.trimmingCharacters(in: .whitespacesAndNewlines).nilIfBlank
            ?? firstURL(in: notes)
            ?? AppLinks.googleCalendarEmbed.absoluteString
        let uid = fields["UID"] ?? "\(summary)-\(startDate.timeIntervalSince1970)"

        return Event(
            id: stableUUID(for: uid),
            type: eventType(summary: summary, metadata: metadata),
            title: summary,
            date: startDate,
            rainDate: metadata.first(of: "rain date", "rain dates").flatMap { parseRainDate($0) },
            hours: metadata["hours"],
            venue: venue,
            address: place.street,
            city: place.city,
            state: place.state,
            zip: place.zip,
            contactName: metadata["contact name"] ?? "Long Island Car Show",
            contactEmail: metadata["contact email"] ?? "",
            contactPhone: metadata.first(of: "contact phone", "organizer phone").map { digitsOnly($0) } ?? "",
            websiteURL: url,
            entryFee: metadata.first(of: "entry fee", "admission") ?? "",
            showCarFee: metadata["show car fee"] ?? "",
            hasVendors: mentionsVendors(metadata: metadata, notes: notes),
            notes: notes,
            weatherSummary: "",
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: nil
        )
    }

    private static func parseDate(value: String, key: String) -> Date? {
        let cleanedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)

        // Must be an exact match: `VALUE=DATE-TIME` also contains "VALUE=DATE", and
        // reading a timed event as all-day silently moves it to midnight.
        if parameter("VALUE", in: key)?.caseInsensitiveCompare("DATE") == .orderedSame {
            return allDayFormatter.date(from: cleanedValue)
        }

        if cleanedValue.hasSuffix("Z") {
            return utcFormatter.date(from: cleanedValue)
        }

        floatingFormatter.timeZone = parameter("TZID", in: key).flatMap(TimeZone.init(identifier:))
            ?? TimeZone(identifier: "America/New_York")
        return floatingFormatter.date(from: cleanedValue)
    }

    /// Reads one parameter out of an ICS property name, e.g. `TZID` from
    /// `DTSTART;TZID=America/New_York`.
    private static func parameter(_ name: String, in key: String) -> String? {
        for component in key.split(separator: ";").dropFirst() {
            let parts = component.split(separator: "=", maxSplits: 1)
            guard parts.count == 2, parts[0].caseInsensitiveCompare(name) == .orderedSame else { continue }
            return String(parts[1]).trimmingCharacters(in: CharacterSet(charactersIn: "\"")).nilIfBlank
        }
        return nil
    }

    private static func parseRainDate(_ value: String) -> Date? {
        var candidate = value.trimmingCharacters(in: .whitespacesAndNewlines)

        // "June 27 and July 11, 2026" — take the first date, borrowing the trailing year.
        if let separator = candidate.range(of: " and ", options: .caseInsensitive) {
            let year = String(candidate.suffix(4))
            let head = candidate[..<separator.lowerBound].trimmingCharacters(in: .whitespaces)
            candidate = head.hasSuffix(year) ? head : "\(head), \(year)"
        }

        return rainDateFormatters.lazy.compactMap { $0.date(from: candidate) }.first
    }

    /// The calendar states the type explicitly; only guess when it doesn't.
    /// Keyword guessing alone misfiles every show hosted by a club with "Cruisers"
    /// in its name — 11 of them on the current calendar.
    private static func eventType(summary: String, metadata: ICSDescriptionMetadata) -> EventType {
        if let declared = metadata["type"].flatMap({ raw in
            EventType.allCases.first { $0.rawValue.caseInsensitiveCompare(raw) == .orderedSame }
        }) {
            return declared
        }

        let text = summary.lowercased()
        if text.contains("car show") || text.contains("swap meet") { return .carShow }
        return text.contains("cruise") || text.contains("cars & coffee") || text.contains("cars and coffee")
            ? .cruiseNight
            : .carShow
    }

    /// `Vendors: Yes/No` is authoritative. Falling back to a bare "vendor" substring
    /// search marks shows that advertise "no outside vendors" as having them.
    static func mentionsVendors(metadata: ICSDescriptionMetadata, notes: String) -> Bool {
        if let declared = metadata["vendors"] {
            return !["no", "none", "n/a", "false", "0"].contains(declared.lowercased())
        }
        return textMentionsVendors(notes)
    }

    private static func digitsOnly(_ value: String) -> String {
        value.filter(\.isNumber)
    }

    private static func firstURL(in text: String) -> String? {
        let range = NSRange(text.startIndex..., in: text)
        return linkDetector?.firstMatch(in: text, options: [], range: range)?.url?.absoluteString
    }

    private static func stableUUID(for string: String) -> UUID {
        var upper: UInt64 = 0xcbf29ce484222325
        var lower: UInt64 = 0x84222325cbf29ce4

        for byte in string.utf8 {
            upper ^= UInt64(byte)
            upper &*= 0x100000001b3
            lower ^= UInt64(byte) << 1
            lower &*= 0x100000001b3
        }

        let hex = String(format: "%016llx%016llx", upper, lower)
        let uuidString = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: uuidString) ?? UUID()
    }
}

private extension String {
    var nilIfBlank: String? {
        let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}

private func unescapedText(_ value: String) -> String {
    // Walk the string once: unescaping in sequential passes lets an escaped
    // backslash ("\\n" — a literal \ followed by n) turn into a newline.
    var result = ""
    result.reserveCapacity(value.count)

    var isEscaped = false
    for character in value {
        guard isEscaped else {
            if character == "\\" { isEscaped = true } else { result.append(character) }
            continue
        }

        switch character {
        case "n", "N": result.append("\n")
        case "\\", ",", ";": result.append(character)
        default:
            result.append("\\")
            result.append(character)
        }
        isEscaped = false
    }

    if isEscaped { result.append("\\") }
    return result
}

/// True when free text advertises vendors, without being fooled by listings that
/// promise the opposite ("no outside vendors", "no vendors").
func textMentionsVendors(_ text: String) -> Bool {
    guard text.localizedCaseInsensitiveContains("vendor") else { return false }

    let negation = try? NSRegularExpression(
        pattern: "\\b(?:no|not|without|zero)\\b(?:\\W+\\w+){0,2}\\W+vendors?\\b",
        options: [.caseInsensitive]
    )
    let range = NSRange(text.startIndex..., in: text)
    return negation?.firstMatch(in: text, options: [], range: range) == nil
}

private extension UIApplication {
    func dismissKeyboard() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

private struct EventDayWeather {
    let shortSummary: String
    let detail: String
}

private struct CachedEventWeather: Codable {
    let signature: String
    let weatherSummary: String
    let weatherDetail: String?
    let latitude: Double?
    let longitude: Double?
    let cachedAt: Date

    func isFresh(for event: Event) -> Bool {
        guard signature == weatherSignature(for: event) else { return false }
        let maxAge: TimeInterval = event.date.timeIntervalSince(.now) > 6 * 24 * 60 * 60 ? 24 * 60 * 60 : 45 * 60
        return cachedAt.addingTimeInterval(maxAge) > .now
    }
}

private func weatherSignature(for event: Event) -> String {
    [
        event.id.uuidString,
        String(event.date.timeIntervalSince1970),
        event.fullAddress,
        event.venue,
        event.city,
        event.state,
        event.zip
    ].joined(separator: "|")
}

private struct EventDayWeatherService {
    private static let isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }()

    private static let isoFallbackFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter
    }()

    static func enrich(events: [Event]) async -> [Event] {
        guard !events.isEmpty else { return [] }

        // First pass: collect unique geocoding queries to resolve concurrently
        var geocodeCache: [String: (latitude: Double, longitude: Double)] = [:]
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)

        // Resolve geocodes serially (shared cache, avoids duplicate requests)
        var preSeeded: [Event] = []
        for event in events {
            var e = event
            guard e.date >= startOfToday else { preSeeded.append(e); continue }
            let days = calendar.dateComponents([.day], from: startOfToday, to: e.date).day ?? 0
            if days <= 6, e.latitude == nil || e.longitude == nil {
                let query = geocodingQuery(for: e)
                if let cached = geocodeCache[query] {
                    e.latitude = cached.latitude
                    e.longitude = cached.longitude
                } else if let resolved = try? await geocode(for: e) {
                    geocodeCache[query] = resolved
                    e.latitude = resolved.latitude
                    e.longitude = resolved.longitude
                }
            }
            preSeeded.append(e)
        }

        // Second pass: fetch forecasts concurrently now that coords are resolved
        return await withTaskGroup(of: Event.self) { group in
            for event in preSeeded {
                group.addTask {
                    await enrich(event: event, geocodeCache: [:])
                }
            }
            var results: [Event] = []
            results.reserveCapacity(events.count)
            for await enriched in group {
                results.append(enriched)
            }
            return results.sorted { $0.date < $1.date }
        }
    }

    private static func enrich(event: Event, geocodeCache: [String: (latitude: Double, longitude: Double)]) async -> Event {
        var updatedEvent = event
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)

        guard event.date >= startOfToday else {
            return updatedEvent
        }

        let daysUntilEvent = calendar.dateComponents([.day], from: startOfToday, to: event.date).day ?? 0
        if daysUntilEvent > 6 {
            if updatedEvent.weatherSummary == "Forecast available closer to event day",
               updatedEvent.weatherDetail == "A full National Weather Service forecast will appear about 7 days before the event." {
                return updatedEvent
            }
            updatedEvent.weatherSummary = "Forecast available closer to event day"
            updatedEvent.weatherDetail = "A full National Weather Service forecast will appear about 7 days before the event."
            return updatedEvent
        }

        if updatedEvent.latitude != nil,
           updatedEvent.longitude != nil,
           !updatedEvent.weatherSummary.isEmpty,
           updatedEvent.weatherDetail != nil {
            return updatedEvent
        }

        do {
            let coordinates: (latitude: Double, longitude: Double)

            if let latitude = event.latitude, let longitude = event.longitude {
                coordinates = (latitude, longitude)
            } else {
                // Coords not available — attempt geocode as a last resort
                let resolved = try await geocode(for: event)
                updatedEvent.latitude = resolved.latitude
                updatedEvent.longitude = resolved.longitude
                coordinates = resolved
            }

            if let forecast = try await forecast(for: updatedEvent, latitude: coordinates.latitude, longitude: coordinates.longitude) {
                updatedEvent.weatherSummary = forecast.shortSummary
                updatedEvent.weatherDetail = forecast.detail
            } else {
                updatedEvent.weatherSummary = "Forecast unavailable"
                updatedEvent.weatherDetail = "The event-day forecast could not be matched yet for this location."
            }
        } catch {
            if updatedEvent.weatherSummary.isEmpty {
                updatedEvent.weatherSummary = "Forecast unavailable"
            }

            if updatedEvent.weatherDetail == nil {
                updatedEvent.weatherDetail = "The National Weather Service forecast could not be loaded right now."
            }
        }

        return updatedEvent
    }

    /// Cache key only — the actual lookups below use narrower queries.
    private static func geocodingQuery(for event: Event) -> String {
        [event.address, event.venue, event.city, event.state, event.zip]
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
            .joined(separator: ", ")
    }

    /// The Census geocoder is precise and unmetered but only resolves real street
    /// addresses, and most listings give a venue and a town instead. Falling back to
    /// Apple's MapKit geocoder is what gets a forecast onto the great majority of events.
    private static func geocode(for event: Event) async throws -> (latitude: Double, longitude: Double) {
        if !event.address.isEmpty, let match = try? await censusGeocode(query: event.fullAddress) {
            return match
        }

        let queries = [
            [event.venue, event.city, event.state, event.zip],
            [event.city, event.state, event.zip]
        ]
            .map { $0.filter { !$0.isEmpty }.joined(separator: ", ") }
            .filter { !$0.isEmpty }

        for query in queries {
            if let match = try? await appleGeocode(query: query) {
                return match
            }
        }

        throw WeatherLookupError.noGeocodeMatch
    }

    private static func appleGeocode(query: String) async throws -> (latitude: Double, longitude: Double) {
        guard let request = MKGeocodingRequest(addressString: query),
              let coordinate = try await request.mapItems.first?.location.coordinate else {
            throw WeatherLookupError.noGeocodeMatch
        }
        return (latitude: coordinate.latitude, longitude: coordinate.longitude)
    }

    private static func censusGeocode(query: String) async throws -> (latitude: Double, longitude: Double) {
        var components = URLComponents(string: "https://geocoding.geo.census.gov/geocoder/locations/onelineaddress")!
        components.queryItems = [
            URLQueryItem(name: "address", value: query),
            URLQueryItem(name: "benchmark", value: "Public_AR_Current"),
            URLQueryItem(name: "format", value: "json")
        ]

        var request = URLRequest(url: components.url!)
        request.setValue("LongIslandCarShow/1.0", forHTTPHeaderField: "User-Agent")

        let (data, _) = try await URLSession.shared.data(for: request)
        let response = try JSONDecoder().decode(CensusGeocodeResponse.self, from: data)

        guard let firstMatch = response.result.addressMatches.first else {
            throw WeatherLookupError.noGeocodeMatch
        }

        return (latitude: firstMatch.coordinates.y, longitude: firstMatch.coordinates.x)
    }

    private static func forecast(for event: Event, latitude: Double, longitude: Double) async throws -> EventDayWeather? {
        var pointsRequest = URLRequest(url: URL(string: "https://api.weather.gov/points/\(latitude),\(longitude)")!)
        pointsRequest.setValue("LongIslandCarShow/1.0", forHTTPHeaderField: "User-Agent")

        let (pointsData, _) = try await URLSession.shared.data(for: pointsRequest)
        let pointsResponse = try JSONDecoder().decode(WeatherPointsResponse.self, from: pointsData)

        var forecastRequest = URLRequest(url: pointsResponse.properties.forecast)
        forecastRequest.setValue("LongIslandCarShow/1.0", forHTTPHeaderField: "User-Agent")

        let (forecastData, _) = try await URLSession.shared.data(for: forecastRequest)
        let forecastResponse = try JSONDecoder().decode(WeatherForecastResponse.self, from: forecastData)

        let matchingPeriods = forecastResponse.properties.periods.filter { period in
            guard let periodDate = date(from: period.startTime) else { return false }
            return Calendar.current.isDate(periodDate, inSameDayAs: event.date)
        }

        guard !matchingPeriods.isEmpty else { return nil }

        let dayPeriod = matchingPeriods.first(where: \.isDaytime)
        let nightPeriod = matchingPeriods.first(where: { !$0.isDaytime })
        let primaryPeriod = dayPeriod ?? matchingPeriods[0]

        let highText = dayPeriod.map { "High \($0.temperature)\($0.temperatureUnit)" }
            ?? (primaryPeriod.isDaytime ? "High \(primaryPeriod.temperature)\(primaryPeriod.temperatureUnit)" : nil)
        let lowText = nightPeriod.map { "Low \($0.temperature)\($0.temperatureUnit)" }
        let temperatureParts = [highText, lowText].compactMap { $0 }
        let temperatureSummary = temperatureParts.joined(separator: ", ")

        let shortSummary = [primaryPeriod.shortForecast, temperatureSummary]
            .filter { !$0.isEmpty }
            .joined(separator: " • ")

        let detailSegments = [
            primaryPeriod.name,
            primaryPeriod.detailedForecast,
            "Wind: \(primaryPeriod.windSpeed) \(primaryPeriod.windDirection)"
        ]
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

        return EventDayWeather(
            shortSummary: shortSummary,
            detail: detailSegments.joined(separator: "\n")
        )
    }

    private static func date(from value: String) -> Date? {
        isoFormatter.date(from: value) ?? isoFallbackFormatter.date(from: value)
    }
}

private enum WeatherLookupError: Error {
    case noGeocodeMatch
}

private struct CensusGeocodeResponse: Decodable {
    struct Result: Decodable {
        struct AddressMatch: Decodable {
            struct Coordinates: Decodable {
                let x: Double
                let y: Double
            }

            let coordinates: Coordinates
        }

        let addressMatches: [AddressMatch]
    }

    let result: Result
}

private struct WeatherPointsResponse: Decodable {
    struct Properties: Decodable {
        let forecast: URL
    }

    let properties: Properties
}

private struct WeatherForecastResponse: Decodable {
    struct Properties: Decodable {
        struct Period: Decodable {
            let name: String
            let startTime: String
            let isDaytime: Bool
            let temperature: Int
            let temperatureUnit: String
            let windSpeed: String
            let windDirection: String
            let shortForecast: String
            let detailedForecast: String
        }

        let periods: [Period]
    }

    let properties: Properties
}

@MainActor
final class EventStore: ObservableObject {
    private static let launchRefreshInterval: TimeInterval = 15 * 60

    @Published private(set) var events: [Event] = []
    @Published var favorites: Set<UUID> = []
    @Published var isLoading = false
    @Published var lastRefresh: Date?
    @Published var errorMessage: String?

    @AppStorage("lics.favoriteIDs") private var favoriteIDsData: Data = Data()
    @AppStorage("lics.lastRefresh") private var lastRefreshInterval: Double = 0
    @AppStorage("lics.googleCalendarEvents") private var googleCalendarEventsData: Data = Data()
    @AppStorage("lics.googleCalendarCacheAt") private var googleCalendarCacheInterval: Double = 0
    @AppStorage("lics.weatherCache") private var weatherCacheData: Data = Data()

    private var googleCalendarEvents: [Event] = []
    private var hasBootstrapped = false
    private var backgroundWarmupTask: Task<Void, Never>?
    private var weatherRefreshGeneration = 0

    func bootstrap() async {
        guard !hasBootstrapped else { return }
        hasBootstrapped = true

        loadFavorites()
        loadLastRefresh()
        loadCachedGoogleCalendarEvents()
        rebuildEvents()

        backgroundWarmupTask?.cancel()
        backgroundWarmupTask = Task { @MainActor in
            await warmLaunchData()
        }
    }

    func refresh() async {
        await performRefresh(showLoading: true, reportErrors: true)
    }

    private func performRefresh(showLoading: Bool, reportErrors: Bool) async {
        if showLoading {
            isLoading = true
        }
        if reportErrors {
            errorMessage = nil
        }
        defer {
            if showLoading {
                isLoading = false
            }
        }

        do {
            googleCalendarEvents = try await GoogleCalendarService.fetchEvents()
            saveCachedGoogleCalendarEvents()
            lastRefresh = .now
            lastRefreshInterval = lastRefresh?.timeIntervalSince1970 ?? 0
        } catch {
            if reportErrors {
                errorMessage = "Unable to refresh Google Calendar right now."
            }
        }

        await refreshWeatherForecasts()
    }

    private func warmLaunchData() async {
        if shouldUseCachedCalendarOnLaunch {
            await refreshWeatherForecasts()
        } else {
            await performRefresh(showLoading: false, reportErrors: false)
        }
    }

    func toggleFavorite(_ event: Event) {
        if favorites.contains(event.id) {
            favorites.remove(event.id)
        } else {
            favorites.insert(event.id)
        }
        saveFavorites()
    }

    func isFavorite(_ event: Event) -> Bool {
        favorites.contains(event.id)
    }

    var favoriteEvents: [Event] {
        events.filter { favorites.contains($0.id) }
    }


    private func saveFavorites() {
        let ids = favorites.map(\.uuidString)
        favoriteIDsData = (try? JSONEncoder().encode(ids)) ?? Data()
    }

    private func loadFavorites() {
        guard let ids = try? JSONDecoder().decode([String].self, from: favoriteIDsData) else { return }
        favorites = Set(ids.compactMap(UUID.init(uuidString:)))
    }

    private func loadLastRefresh() {
        guard lastRefreshInterval > 0 else { return }
        lastRefresh = Date(timeIntervalSince1970: lastRefreshInterval)
    }

    private func loadCachedGoogleCalendarEvents() {
        guard let decoded = try? JSONDecoder().decode([Event].self, from: googleCalendarEventsData) else { return }
        googleCalendarEvents = decoded
    }

    private func rebuildEvents() {
        events = currentBaseEvents
    }

    private var currentBaseEvents: [Event] {
        mergeEvents(googleCalendarEvents + curatedEvents)
    }

    // Curated, hand-maintained listings (Long Island Car Club Council, Vanderbilt
    // Cup Races, Tesla Owners Club NYS, and bundled samples). These are merged with
    // the live Google Calendar feed and de-duplicated by `eventSignature`, so the
    // directory is never empty even if the network feed is slow or unreachable.
    private var curatedEvents: [Event] {
        LongIslandCarClubCouncilEvents.events
            + VanderbiltCupRacesEvents.events
            + TOCNYSEvents.events
            + SampleData.events
    }

    private var shouldUseCachedCalendarOnLaunch: Bool {
        guard googleCalendarCacheInterval > 0 else { return false }
        return Date.now.timeIntervalSince1970 - googleCalendarCacheInterval < Self.launchRefreshInterval
    }

    private func refreshWeatherForecasts() async {
        let baseEventsSnapshot = currentBaseEvents
        let weatherCacheSnapshot = weatherCache
        let cachedBaseEvents = baseEventsSnapshot.map { applyCachedWeather(to: $0, using: weatherCacheSnapshot) }
        weatherRefreshGeneration += 1
        let refreshGeneration = weatherRefreshGeneration

        // Run all the heavy network work off the main actor so the UI never freezes
        let enrichedBaseEvents = await Task.detached(priority: .utility) {
            await EventDayWeatherService.enrich(events: cachedBaseEvents)
        }.value

        guard refreshGeneration == weatherRefreshGeneration else { return }

        // Persist only the resolved weather (keyed by event ID). We intentionally do
        // not write the merged/curated set back into `googleCalendarEvents`, so the
        // feed cache stays clean and curated listings are re-merged fresh each launch.
        updateWeatherCache(with: enrichedBaseEvents)

        events = mergeEvents(enrichedBaseEvents)
    }

    /// Collapses the same show appearing in more than one source, keeping the first
    /// listing (the live calendar) and folding in any detail only the other one had.
    private func mergeEvents(_ events: [Event]) -> [Event] {
        var order: [String] = []
        var merged: [String: Event] = [:]

        for event in events {
            let signature = eventSignature(for: event)
            if let existing = merged[signature] {
                merged[signature] = existing.mergingMissingDetails(from: event)
            } else {
                order.append(signature)
                merged[signature] = event
            }
        }

        return order
            .compactMap { merged[$0] }
            .sorted { $0.date < $1.date }
    }

    private func eventSignature(for event: Event) -> String {
        EventDeduplication.signature(for: event)
    }

    private func saveCachedGoogleCalendarEvents() {
        googleCalendarEventsData = (try? JSONEncoder().encode(googleCalendarEvents)) ?? Data()
        googleCalendarCacheInterval = Date.now.timeIntervalSince1970
    }

    private var weatherCache: [String: CachedEventWeather] {
        get {
            (try? JSONDecoder().decode([String: CachedEventWeather].self, from: weatherCacheData)) ?? [:]
        }
        set {
            weatherCacheData = (try? JSONEncoder().encode(newValue)) ?? Data()
        }
    }

    private func applyCachedWeather(to event: Event, using cache: [String: CachedEventWeather]) -> Event {
        guard let cached = cache[event.id.uuidString], cached.isFresh(for: event) else { return event }
        var updated = event
        updated.weatherSummary = cached.weatherSummary
        updated.weatherDetail = cached.weatherDetail
        updated.latitude = cached.latitude
        updated.longitude = cached.longitude
        return updated
    }

    private func updateWeatherCache(with events: [Event]) {
        var updatedCache = weatherCache
        for event in events {
            guard !event.weatherSummary.isEmpty || event.weatherDetail != nil || event.latitude != nil || event.longitude != nil else {
                continue
            }

            updatedCache[event.id.uuidString] = CachedEventWeather(
                signature: weatherSignature(for: event),
                weatherSummary: event.weatherSummary,
                weatherDetail: event.weatherDetail,
                latitude: event.latitude,
                longitude: event.longitude,
                cachedAt: .now
            )
        }
        weatherCache = updatedCache
    }

}

struct RootTabView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.accessibilityReduceMotion) private var systemReduceMotion
    @AppStorage("lics.reduceAppMotion") private var reduceAppMotion = false
    @AppStorage("lics.comfortableLayout") private var comfortableLayout = false
    @AppStorage("lics.accentMode") private var accentModeRaw = AppAccentMode.show.rawValue
    @State private var selectedTab: AppTab = .events

    var body: some View {
        TabView(selection: $selectedTab) {
            EventsHomeView()
                .safeAreaInset(edge: .bottom, spacing: 0) { AdBannerView() }
                .tag(AppTab.events)
                .tabItem { Label("Events", systemImage: "car.2.fill") }

            FavoritesView()
                .tag(AppTab.favorites)
                .tabItem { Label("Favorites", systemImage: "heart.fill") }

            MyCarView()
                .tag(AppTab.myCar)
                .tabItem { Label("My Car", systemImage: "steeringwheel") }

            SubmitEventView()
                .tag(AppTab.submit)
                .tabItem { Label("Submit", systemImage: "square.and.pencil") }

            SettingsAboutView()
                .tag(AppTab.settings)
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .tabViewStyle(.automatic)
        .symbolRenderingMode(.hierarchical)
        .background(Color.clear)
        .toolbarBackground(.hidden, for: .tabBar)
        .toolbarColorScheme(.dark, for: .tabBar)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(shouldReduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.88), value: selectedTab)
        .onAppear {
            applyTabBarBranding()
        }
        .onChange(of: accentModeRaw) { _, _ in
            applyTabBarBranding()
        }
        .environment(\.defaultMinListRowHeight, comfortableLayout ? 64 : 54)
        .environment(\.defaultMinListHeaderHeight, comfortableLayout ? 34 : 28)
        .onOpenURL { url in
            guard MyCarMeetStore.record(url: url) else { return }
            selectedTab = .myCar
        }
    }

    private var shouldReduceMotion: Bool { reduceAppMotion || systemReduceMotion }

    private func applyTabBarBranding() {
        let racingGreen = UIColor(red: 0.047, green: 0.122, blue: 0.078, alpha: 0.94)
        let menuLabel = UIColor.label
        let mutedMenuLabel = UIColor.label.withAlphaComponent(0.82)

        // Active icon/label uses the user's chosen accent, kept legible against the
        // bar's material — the default "Racing Green" is otherwise the same colour
        // as the dark-mode bar, leaving the selected tab dimmer than the rest.
        let storedRaw = UserDefaults.standard.string(forKey: "lics.accentMode") ?? AppAccentMode.show.rawValue
        let accent = AppAccentMode(rawValue: storedRaw) ?? .show
        let uiAccent = UIColor(AppTheme.selectionTint(for: accent.color))

        let tabFont = AppFontRegistry.font(
            named: AppFontRegistry.barlowCondensedBold,
            size: 12,
            fallbackWeight: .bold
        )

        let appearance = UITabBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = racingGreen
        appearance.shadowColor = .clear
        appearance.selectionIndicatorTintColor = uiAccent.withAlphaComponent(0.22)

        let normalTitleAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: mutedMenuLabel, .font: tabFont
        ]
        let selectedTitleAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: menuLabel, .font: tabFont
        ]

        for itemAppearance in [
            appearance.stackedLayoutAppearance,
            appearance.inlineLayoutAppearance,
            appearance.compactInlineLayoutAppearance
        ] {
            itemAppearance.normal.iconColor = mutedMenuLabel
            itemAppearance.normal.titleTextAttributes = normalTitleAttributes
            itemAppearance.selected.iconColor = uiAccent
            itemAppearance.selected.titleTextAttributes = selectedTitleAttributes
            itemAppearance.focused.iconColor = uiAccent
            itemAppearance.focused.titleTextAttributes = selectedTitleAttributes
        }

        UITabBar.appearance().standardAppearance   = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        UITabBar.appearance().isTranslucent = true
        UITabBar.appearance().unselectedItemTintColor = mutedMenuLabel
        UITabBarItem.appearance().setTitleTextAttributes(normalTitleAttributes, for: .normal)
        UITabBarItem.appearance().setTitleTextAttributes(selectedTitleAttributes, for: .selected)

        // Force existing tab bar instances to update immediately
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .forEach { window in
                window.rootViewController?.view.applyToSubviews(ofType: UITabBar.self) { tabBar in
                    tabBar.standardAppearance = appearance
                    tabBar.scrollEdgeAppearance = appearance
                    tabBar.isTranslucent = true
                    tabBar.unselectedItemTintColor = mutedMenuLabel
                    tabBar.tintColor = uiAccent
                    tabBar.setNeedsLayout()
                }
            }
    }
}


private enum AppTab: Hashable {
    case events
    case favorites
    case myCar
    case submit
    case settings
}

private enum EventTimeFilter: String, CaseIterable, Identifiable {
    case upcoming = "Upcoming"
    case weekend = "This Weekend"
    case all = "All"

    var id: String { rawValue }
}

struct EventsHomeView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var selectedType: EventType = .carShow
    @State private var selectedTimeFilter: EventTimeFilter = .upcoming
    @State private var searchText = ""
    @State private var vendorsOnly = false
    @State private var refreshErrorMessage = ""
    @State private var isShowingRefreshError = false

    private var matchingEventsCount: Int {
        filteredEvents.count
    }

    private var savedCount: Int {
        store.favoriteEvents.count
    }

    private var nextEventDateText: String {
        filteredEvents.first?.date.formatted(date: .abbreviated, time: .omitted) ?? "To be announced"
    }

    private var filteredEvents: [Event] {
        store.events
            .filter { $0.type == selectedType }
            .filter(matchesSelectedTimeFilter)
            .filter { !vendorsOnly || $0.hasVendors }
            .filter {
                searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                $0.searchBlob.contains(searchText.lowercased())
            }
            .sorted { $0.date < $1.date }
    }

    /// Deals keyed by the event they follow. Someone searching wants a particular
    /// show, so search results stay free of them.
    private func deals(among events: [Event]) -> [Event.ID: PartnerOffer] {
        guard searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return [:] }
        return DealPlacement.deals(
            after: events.map(\.id),
            from: PartnerOffer.eventsList,
            day: DealPlacement.dayNumber()
        )
    }

    private func matchesSelectedTimeFilter(_ event: Event) -> Bool {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)

        switch selectedTimeFilter {
        case .upcoming:
            return event.date >= startOfToday
        case .weekend:
            return weekendInterval.contains(event.date)
        case .all:
            return true
        }
    }

    private var weekendInterval: DateInterval {
        let calendar = Calendar.current
        let startOfToday = calendar.startOfDay(for: .now)
        let weekday = calendar.component(.weekday, from: startOfToday)
        let daysUntilFriday = (6 - weekday + 7) % 7
        let friday = calendar.date(byAdding: .day, value: daysUntilFriday, to: startOfToday) ?? startOfToday
        let monday = calendar.date(byAdding: .day, value: 3, to: friday) ?? friday
        return DateInterval(start: friday, end: monday)
    }

    var body: some View {
        let filteredEvents = filteredEvents
        let dealsByEventID = deals(among: filteredEvents)
        let matchingEventsCount = filteredEvents.count
        let nextEventDateText = filteredEvents.first?.date.formatted(date: .abbreviated, time: .omitted) ?? "To be announced"

        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)
            let horizontalPadding = LayoutGuide.horizontalPadding(for: proxy.size.width)

            ZStack {
                AppTheme.pageGradient(for: colorScheme)
                    .ignoresSafeArea()

                NavigationStack {
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 18) {
                            headerBlock(
                                matchingEventsCount: matchingEventsCount,
                                nextEventDateText: nextEventDateText,
                                isCompactLayout: isCompactLayout,
                                availableWidth: proxy.size.width
                            )
                                .padding(.horizontal, horizontalPadding)
                                .padding(.top, proxy.safeAreaInsets.top + 12)

                            if filteredEvents.isEmpty {
                                ContentUnavailableView(
                                    "No events found",
                                    systemImage: "calendar.badge.exclamationmark",
                                    description: Text("Try changing the event type, turning off vendor-only filtering, or clearing your search.")
                                )
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, horizontalPadding)
                                .padding(.top, 12)
                            } else {
                                ForEach(Array(filteredEvents.enumerated()), id: \.element.id) { index, event in
                                    NavigationLink(value: event) {
                                        EventRow(event: event, isFavorite: store.isFavorite(event))
                                    }
                                    .buttonStyle(.plain)
                                    .padding(.horizontal, horizontalPadding)
                                    .accessibilityHint("Opens event details")
                                    // The row above the ad claims it, so the ad is ready as you scroll.
                                    .claimsNativeAd("events-\(index + 1)", when: (index + 1).isMultiple(of: 5) && index + 1 < filteredEvents.count)
                                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                        Button {
                                            store.toggleFavorite(event)
                                        } label: {
                                            Label(store.isFavorite(event) ? "Unsave" : "Save",
                                                  systemImage: store.isFavorite(event) ? "heart.slash" : "heart")
                                        }
                                    }
                                    if (index + 1).isMultiple(of: 5), index + 1 < filteredEvents.count {
                                        NativeAdCard(slot: "events-\(index + 1)").padding(.horizontal, horizontalPadding)
                                    }

                                    if let deal = dealsByEventID[event.id] {
                                        DealCard(offer: deal)
                                            .padding(.horizontal, horizontalPadding)
                                    }
                                }
                                DeveloperPlacementCard().padding(.horizontal, horizontalPadding)
                            }
                        }
                        .padding(.bottom, max(proxy.safeAreaInsets.bottom, 16) + 164)
                    }
                    .contentMargins(.top, 0, for: .scrollContent)
                    .background {
                        heroLogoBackground(screenSize: proxy.size)
                    }
                    .scrollDismissesKeyboard(.immediately)
                    .navigationDestination(for: Event.self) { event in
                        EventDetailView(event: event)
                    }
                    .refreshable {
                        await store.refresh()
                    }
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            if store.isLoading {
                                ProgressView()
                                    .accessibilityLabel("Refreshing events")
                            }
                        }
                    }
                }
                .toolbar(.hidden, for: .navigationBar)
                .toolbarBackground(.hidden, for: .navigationBar)
                .alert("Refresh Problem", isPresented: $isShowingRefreshError) {
                    Button("OK", role: .cancel) {
                        refreshErrorMessage = ""
                        store.errorMessage = nil
                    }
                } message: {
                    Text(refreshErrorMessage)
                }
                .onChange(of: store.errorMessage) { _, newValue in
                    guard let newValue, !newValue.isEmpty else { return }
                    refreshErrorMessage = newValue
                    isShowingRefreshError = true
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .ignoresSafeArea(.container, edges: .bottom)
    }

    private func heroLogoBackground(screenSize: CGSize) -> some View {
        AppTheme.pageGradient(for: colorScheme)
            .ignoresSafeArea()
    }

    private func headerBlock(matchingEventsCount: Int, nextEventDateText: String, isCompactLayout: Bool, availableWidth: CGFloat) -> some View {
        let pad = LayoutGuide.cardPadding(for: availableWidth, dynamicTypeSize: dynamicTypeSize)

        return VStack(alignment: .leading, spacing: 0) {

            // ── Hero stripe ─────────────────────────────────────────────────
            VStack(alignment: .leading, spacing: 4) {
                Text("Long Island's Premier Car Show Directory")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.brandGold.opacity(0.8))

                Text("Long Island\nCar Show")
                    .font(isCompactLayout ? .system(size: 36, weight: .heavy) : .system(size: 42, weight: .heavy))
                    .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863))
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)

                Text("Cruise nights, car shows & swap meets")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863).opacity(0.6))
                    .padding(.top, 2)
            }
            .padding(.horizontal, pad)
            .padding(.top, pad + 4)
            .padding(.bottom, pad)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.brandRed)
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(AppTheme.brandGold)
                    .frame(height: 2)
            }

            // ── Stats row ───────────────────────────────────────────────────
            islandSummaryStrip(matchingEventsCount: matchingEventsCount, nextEventDateText: nextEventDateText)
                .contentTransition(.numericText())
                .padding(.horizontal, pad)
                .padding(.top, 14)

            // ── Search ──────────────────────────────────────────────────────
            headerSearchField
                .padding(.horizontal, pad)
                .padding(.top, 12)

            // ── Filters ─────────────────────────────────────────────────────
            VStack(alignment: .leading, spacing: 10) {
                Picker("Event Type", selection: $selectedType) {
                    ForEach(EventType.allCases) { type in
                        Label(type.rawValue, systemImage: type.symbol).tag(type)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Event type")

                Picker("Date Range", selection: $selectedTimeFilter) {
                    ForEach(EventTimeFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityLabel("Date range")

                Toggle(isOn: $vendorsOnly) {
                    Label("Vendor events only", systemImage: "storefront")
                        .font(.subheadline.weight(.semibold))
                }
                .toggleStyle(.switch)

            }
            .padding(.horizontal, pad)
            .padding(.top, 12)

            // ── Active filter pills ─────────────────────────────────────────
            if selectedTimeFilter != .upcoming || vendorsOnly || !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) { filterPills }
                        .padding(.horizontal, pad)
                }
                .padding(.top, 10)
            }

            // ── Last refresh ────────────────────────────────────────────────
            if let lastRefresh = store.lastRefresh {
                Label("Updated \(lastRefresh.formatted(date: .abbreviated, time: .shortened))", systemImage: "clock.arrow.circlepath")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(AppTheme.brandGold)
                    .padding(.horizontal, pad)
                    .padding(.top, 10)
            }

            Spacer(minLength: pad)
        }
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(AppTheme.elevatedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 18, y: 9)
    }

    private var islandIdentityBand: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 7) {
                ForEach(["Captree", "Oyster Bay", "Riverhead", "Montauk"], id: \.self) { place in
                    islandPlace(place)
                }
            }
        }
    }

    private func islandPlace(_ title: String) -> some View {
        Text(title.uppercased())
            .font(.caption.weight(.bold))
            .kerning(1.2)
            .foregroundStyle(AppTheme.brandGold)
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .background(
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(AppTheme.brandRed)
            )
    }

    private func islandSummaryStrip(matchingEventsCount: Int, nextEventDateText: String) -> some View {
        HStack(spacing: 0) {
            islandSummaryItem(title: "Showing", value: "\(matchingEventsCount)", subtitle: selectedType.rawValue, systemImage: "calendar.badge.clock")
            islandDivider
            islandSummaryItem(title: "Next", value: nextEventDateText, subtitle: "On deck", systemImage: "flag.checkered.2.crossed")
            islandDivider
            islandSummaryItem(title: "Saved", value: "\(store.favoriteEvents.count)", subtitle: "Favorites", systemImage: "heart.fill")
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 14)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(AppTheme.brandRed)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(AppTheme.brandGold.opacity(0.35), lineWidth: 1)
        )
    }

    private func islandSummaryItem(title: String, value: String, subtitle: String, systemImage: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Label(title.uppercased(), systemImage: systemImage)
                .font(.caption.weight(.bold))
                .kerning(0.6)
                .foregroundStyle(AppTheme.brandGold.opacity(0.8))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .allowsTightening(true)

            Text(value)
                .font(.headline.weight(.heavy))
                .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863))
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863).opacity(0.5))
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var islandDivider: some View {
        Rectangle()
            .fill(AppTheme.brandGold.opacity(0.25))
            .frame(width: 1, height: 44)
            .padding(.horizontal, 10)
    }

    @ViewBuilder
    private var filterPills: some View {
        if selectedTimeFilter != .upcoming {
            Pill(text: selectedTimeFilter.rawValue, systemImage: "calendar")
        }
        Pill(text: selectedType.rawValue, systemImage: selectedType.symbol)
        if vendorsOnly {
            Pill(text: "Vendor friendly", systemImage: "storefront.fill")
        }
        if !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            Pill(text: "Search active", systemImage: "magnifyingglass")
        }
    }

    private var headerSearchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(AppTheme.brandGold)
                .font(.system(size: 15, weight: .semibold))

            TextField("Search by show, venue, or town", text: $searchText)
                .font(.subheadline.weight(.semibold))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
                .onSubmit { UIApplication.shared.dismissKeyboard() }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppTheme.brandRed.opacity(colorScheme == .dark ? 0.6 : 0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
    }
}

struct FavoritesView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme

    private var sortedFavorites: [Event] {
        store.favoriteEvents.sorted(by: { $0.date < $1.date })
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                AppTheme.pageGradient(for: colorScheme)
                    .ignoresSafeArea()

                NavigationStack {
                    List {
                        Section {
                            VStack(alignment: .leading, spacing: 16) {
                                ScreenIntroCard(
                                    eyebrow: "Favorites",
                                    title: "Your weekend shortlist",
                                    message: "Keep the events you care about close at hand so you're ready when the next Long Island car weekend comes together.",
                                    systemImage: "heart.fill"
                                )

                                MetricTile(title: "Saved Events", value: "\(sortedFavorites.count)", subtitle: "Ready to revisit", systemImage: "heart.fill")
                            }
                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 12, trailing: 16))
                            .listRowBackground(Color.clear)
                        }

                        if sortedFavorites.isEmpty {
                            ContentUnavailableView(
                                "No favorites yet",
                                systemImage: "heart.slash",
                                description: Text("Save events to build a quick shortlist for the weekend.")
                            )
                        } else {
                            Section("Saved Events") {
                                ForEach(Array(sortedFavorites.enumerated()), id: \.element.id) { index, event in
                                    NavigationLink(value: event) {
                                        EventRow(event: event, isFavorite: true)
                                    }
                                    .buttonStyle(.plain)
                                    .claimsNativeAd("favorites-\(index + 1)", when: (index + 1).isMultiple(of: 4) && index + 1 < sortedFavorites.count)
                                    if (index + 1).isMultiple(of: 4), index + 1 < sortedFavorites.count,
                                       NativeAdStore.shared.isReady("favorites-\(index + 1)") {
                                        NativeAdCard(slot: "favorites-\(index + 1)")
                                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                                            .listRowBackground(Color.clear)
                                    }
                                }
                            }
                        }
                    }
                    .background(Color.clear)
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 82)
                    .navigationDestination(for: Event.self) { event in
                        EventDetailView(event: event)
                    }
                    .navigationTitle("Favorites")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                    .toolbarColorScheme(.dark, for: .navigationBar)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct CarProfile: Codable, Hashable {
    var nickname = ""
    var year = ""
    var make = ""
    var model = ""
    var trim = ""
    var color = ""
    var plate = ""
    var hometown = ""
    var carClub = ""
    var showClass = ""
    var engine = ""
    var transmission = ""
    var modifications = ""
    var story = ""
    var emergencyContact = ""

    var displayName: String {
        if !nickname.trimmedForDisplay.isEmpty {
            return nickname.trimmedForDisplay
        }

        let parts = [year, make, model]
            .map(\.trimmedForDisplay)
            .filter { !$0.isEmpty }
        return parts.isEmpty ? "My Car" : parts.joined(separator: " ")
    }

    var subtitle: String {
        let parts = [color, trim, showClass]
            .map(\.trimmedForDisplay)
            .filter { !$0.isEmpty }
        return parts.isEmpty ? "Add the details you want handy at shows." : parts.joined(separator: " • ")
    }

    var hasContent: Bool {
        [
            nickname, year, make, model, trim, color, plate, hometown, carClub,
            showClass, engine, transmission, modifications, story, emergencyContact
        ]
        .contains { !$0.trimmedForDisplay.isEmpty }
    }
}

struct MetCarRecord: Identifiable, Codable, Hashable {
    let id: String
    var displayName: String
    var metAt: Date
}

enum MyCarMeetStore {
    static let recordsKey = "lics.metCars"

    static var records: [MetCarRecord] {
        get {
            guard let data = UserDefaults.standard.data(forKey: recordsKey),
                  let decoded = try? JSONDecoder().decode([MetCarRecord].self, from: data) else {
                return []
            }
            return decoded.sorted { $0.metAt > $1.metAt }
        }
        set {
            let sortedRecords = newValue.sorted { $0.metAt > $1.metAt }
            UserDefaults.standard.set((try? JSONEncoder().encode(sortedRecords)) ?? Data(), forKey: recordsKey)
        }
    }

    static func record(url: URL) -> Bool {
        guard url.scheme == "longislandcarshow",
              url.host == "meet-car",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let id = components.queryItems?.first(where: { $0.name == "id" })?.value,
              !id.isEmpty else {
            return false
        }

        let name = components.queryItems?.first(where: { $0.name == "name" })?.value?.trimmedForDisplay
        var existingRecords = records
        if let index = existingRecords.firstIndex(where: { $0.id == id }) {
            existingRecords[index].displayName = name?.isEmpty == false ? name! : existingRecords[index].displayName
            existingRecords[index].metAt = .now
        } else {
            existingRecords.append(MetCarRecord(id: id, displayName: name?.isEmpty == false ? name! : "Show Guest", metAt: .now))
        }
        records = existingRecords
        return true
    }
}

struct MyCarView: View {
    @AppStorage("lics.myCarProfile") private var carProfileData: Data = Data()
    @AppStorage("lics.myCarID") private var carID = UUID().uuidString
    @AppStorage(MyCarMeetStore.recordsKey) private var metCarsData: Data = Data()
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var draft = CarProfile()
    @State private var isShowingEditor = false
    @State private var showResetConfirmation = false

    private var savedProfile: CarProfile {
        guard let decoded = try? JSONDecoder().decode(CarProfile.self, from: carProfileData) else {
            return CarProfile()
        }
        return decoded
    }

    private var metCars: [MetCarRecord] {
        guard let decoded = try? JSONDecoder().decode([MetCarRecord].self, from: metCarsData) else {
            return []
        }
        return decoded.sorted { $0.metAt > $1.metAt }
    }

    private var meetURL: URL {
        var components = URLComponents()
        components.scheme = "longislandcarshow"
        components.host = "meet-car"
        components.queryItems = [
            URLQueryItem(name: "id", value: carID),
            URLQueryItem(name: "name", value: draft.displayName)
        ]
        return components.url ?? URL(string: "longislandcarshow://meet-car?id=\(carID)")!
    }

    var body: some View {
        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)

            NavigationStack {
                ZStack {
                    AppTheme.pageGradient(for: colorScheme)
                        .ignoresSafeArea()

                    List {
                        Section {
                            tradingCard(profile: draft, isCompactLayout: isCompactLayout)
                                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 10, trailing: 16))
                                .listRowBackground(Color.clear)
                        }

                        Section("Show Connection Tally") {
                            connectionTally
                        }

                        if draft.hasContent {
                            Section {
                                Button {
                                    isShowingEditor = true
                                } label: {
                                    Label("Edit My Car", systemImage: "pencil.circle.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.borderedProminent)
                                .controlSize(.large)
                            }

                            carDetailsSections
                        } else {
                            Section {
                                ContentUnavailableView(
                                    "No car added yet",
                                    systemImage: "steeringwheel",
                                    description: Text("Add your vehicle details so they are ready for registration desks, meetups, and show days.")
                                )

                                Button {
                                    isShowingEditor = true
                                } label: {
                                    Label("Add My Car", systemImage: "plus.circle.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.borderedProminent)
                                .controlSize(.large)

                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 82)
                }
                .navigationTitle("My Car")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Edit") {
                            isShowingEditor = true
                        }
                    }

                    if draft.hasContent {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Clear", role: .destructive) {
                                showResetConfirmation = true
                            }
                        }
                    }
                }
                .confirmationDialog("Clear car profile?", isPresented: $showResetConfirmation, titleVisibility: .visible) {
                    Button("Clear My Car", role: .destructive) {
                        draft = CarProfile()
                        saveDraft()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("This removes the saved car information from this device.")
                }
                .sheet(isPresented: $isShowingEditor) {
                    CarProfileEditorSheet(
                        profile: $draft,
                        onSave: saveDraft,
                        onCancel: {
                            draft = savedProfile
                        }
                    )
                }
            }
            .onAppear {
                draft = savedProfile
            }
        }
    }

    private func tradingCard(profile: CarProfile, isCompactLayout: Bool) -> some View {
        VStack(spacing: 0) {
            tradingCardHeader(profile: profile)

            VStack(alignment: .leading, spacing: 14) {
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 16) {
                        carHero(profile: profile, isCompactLayout: isCompactLayout)
                        Spacer(minLength: 8)
                        meetQRCode(profile: profile)
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        carHero(profile: profile, isCompactLayout: isCompactLayout)
                        meetQRCode(profile: profile)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }

                tradingCardStats(profile: profile)

                HStack(spacing: 10) {
                    Label("Scan to log a show connection", systemImage: "qrcode.viewfinder")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(AppTheme.accentInk)

                    Spacer(minLength: 8)

                    Text("\(metCars.count) \(metCars.count == 1 ? "connection" : "connections")")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(AppTheme.brandRed))
                }
                .padding(.top, 2)

                Text("Your tally counts the unique car cards you scan at shows.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: colorScheme == .dark
                            ? [AppTheme.elevatedSurface, AppTheme.brandRedSurface]
                            : [Color.white, AppTheme.brandRedSurface.opacity(0.82)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(
                    LinearGradient(
                        colors: [AppTheme.brandGold.opacity(0.95), AppTheme.brandRed.opacity(0.75), AppTheme.brandRedBorder],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 2
                )
        )
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 20, y: 10)
    }

    private var connectionTally: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Cars met")
                        .font(.headline)
                        .foregroundStyle(AppTheme.ink)

                    Text("Your running show connection tally")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 12)

                Text("\(metCars.count)")
                    .font(.system(.largeTitle, design: .rounded).weight(.black))
                    .foregroundStyle(AppTheme.accentInk)
            }

            Text("Scan another guest's car card at a show to add that vehicle to your tally. Each unique card counts once, so scanning the same card again updates your latest connection without increasing the total.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            if let lastMet = metCars.first {
                LabeledContent("Latest connection") {
                    Text(lastMet.displayName)
                        .lineLimit(1)
                }
                .font(.subheadline)
            } else {
                Label("No connections logged yet. Start by scanning another car card.", systemImage: "qrcode.viewfinder")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(AppTheme.accentInk)
            }
        }
        .padding(.vertical, 4)
    }

    private func tradingCardHeader(profile: CarProfile) -> some View {
        HStack(alignment: .center, spacing: 10) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Long Island Car Show")
                    .font(.caption.weight(.black))
                    .foregroundStyle(.white)
                    .textCase(.uppercase)

                Text("Collector Garage Card")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.white.opacity(0.82))
                    .textCase(.uppercase)
            }

            Spacer(minLength: 8)

            Text(profile.year.trimmedForDisplay.isEmpty ? "2026" : profile.year.trimmedForDisplay)
                .font(.headline.weight(.black))
                // Sits on the gold capsule, which stays gold on dark.
                .foregroundStyle(AppTheme.brandRedDark)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(AppTheme.brandGold)
                )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            LinearGradient(
                colors: [AppTheme.brandRedDark, AppTheme.brandRed],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }

    private func carHero(profile: CarProfile, isCompactLayout: Bool) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [AppTheme.brandRed.opacity(0.95), AppTheme.brandGold.opacity(0.85)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Image(systemName: "steeringwheel")
                    .font(.title2.weight(.black))
                    .foregroundStyle(.white)
            }
            .frame(width: 72, height: 86)
            .overlay(alignment: .bottomTrailing) {
                Image(systemName: "star.fill")
                    .font(.caption.weight(.black))
                    .foregroundStyle(AppTheme.brandGold)
                    .padding(8)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Featured Ride".uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.accentInk)

                Text(profile.displayName)
                    .font(isCompactLayout ? .title3.weight(.bold) : .title2.weight(.bold))
                    .foregroundStyle(AppTheme.ink)
                    .fixedSize(horizontal: false, vertical: true)

                Text(profile.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            if profile.hasContent {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        carPills(for: profile)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        carPills(for: profile)
                    }
                }
            }
        }
    }

    private func meetQRCode(profile: CarProfile) -> some View {
        VStack(spacing: 9) {
            Text("Scan Card")
                .font(.caption.weight(.black))
                .foregroundStyle(AppTheme.accentInk)
                .textCase(.uppercase)

            QRCodeImage(payload: meetURL.absoluteString)
                .frame(width: 116, height: 116)
                .padding(9)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.white)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(AppTheme.ink.opacity(0.16), lineWidth: 1)
                )

            Text(profile.displayName)
                .font(.caption2.weight(.bold))
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("QR code for meeting this car")
    }

    private func tradingCardStats(profile: CarProfile) -> some View {
        LazyVGrid(
            columns: [GridItem(.adaptive(minimum: 86), spacing: 8)],
            alignment: .leading,
            spacing: 8
        ) {
            tradingCardStat(title: "Make", value: profile.make.trimmedForDisplay, fallback: "Add")
            tradingCardStat(title: "Model", value: profile.model.trimmedForDisplay, fallback: "Details")
            tradingCardStat(title: "Class", value: profile.showClass.trimmedForDisplay, fallback: "Open")
            tradingCardStat(title: "Club", value: profile.carClub.trimmedForDisplay, fallback: "Solo")
        }
    }

    private func tradingCardStat(title: String, value: String, fallback: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title.uppercased())
                .font(.caption2.weight(.black))
                .foregroundStyle(AppTheme.accentInk)

            Text(value.isEmpty ? fallback : value)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppTheme.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppTheme.calloutSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.65), lineWidth: 1)
        )
    }

    @ViewBuilder
    private func carPills(for profile: CarProfile) -> some View {
        if !profile.hometown.trimmedForDisplay.isEmpty {
            Pill(text: profile.hometown.trimmedForDisplay, systemImage: "mappin.and.ellipse")
        }

        if !profile.carClub.trimmedForDisplay.isEmpty {
            Pill(text: profile.carClub.trimmedForDisplay, systemImage: "person.3.fill")
        }

        if !profile.plate.trimmedForDisplay.isEmpty {
            Pill(text: profile.plate.trimmedForDisplay, systemImage: "rectangle.inset.filled")
        }
    }

    @ViewBuilder
    private var carDetailsSections: some View {
        Section("Basics") {
            profileField("Nickname", text: $draft.nickname)
            profileField("Year", text: $draft.year, keyboardType: .numberPad)
            profileField("Make", text: $draft.make)
            profileField("Model", text: $draft.model)
            profileField("Trim", text: $draft.trim)
            profileField("Color", text: $draft.color)
        }

        Section("Show Details") {
            profileField("Plate", text: $draft.plate)
            profileField("Hometown", text: $draft.hometown)
            profileField("Car Club", text: $draft.carClub)
            profileField("Show Class", text: $draft.showClass)
        }

        Section("Specs") {
            profileField("Engine", text: $draft.engine)
            profileField("Transmission", text: $draft.transmission)
            profileField("Modifications", text: $draft.modifications, axis: .vertical)
        }

        Section {
            profileField("Story", text: $draft.story, axis: .vertical)
            profileField("Emergency Contact", text: $draft.emergencyContact)
        } header: {
            Text("Notes")
        } footer: {
            Text("Saved only on this device. Avoid storing anything you would not want visible at a show.")
        }
    }

    @ViewBuilder
    private func profileField(
        _ title: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        axis: Axis = .horizontal
    ) -> some View {
        if !text.wrappedValue.trimmedForDisplay.isEmpty {
            LabeledContent(title) {
                Text(text.wrappedValue.trimmedForDisplay)
                    .multilineTextAlignment(.trailing)
            }
        }
    }

    private func saveDraft() {
        draft = draft.normalized
        carProfileData = (try? JSONEncoder().encode(draft)) ?? Data()
    }
}

private struct CarProfileEditorSheet: View {
    @Binding var profile: CarProfile
    let onSave: () -> Void
    let onCancel: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var didSave = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Basics") {
                    editorField("Nickname", text: $profile.nickname)
                    editorField("Year", text: $profile.year, keyboardType: .numberPad)
                    editorField("Make", text: $profile.make)
                    editorField("Model", text: $profile.model)
                    editorField("Trim", text: $profile.trim)
                    editorField("Color", text: $profile.color)
                }

                Section("Show Details") {
                    editorField("Plate", text: $profile.plate)
                    editorField("Hometown", text: $profile.hometown)
                    editorField("Car Club", text: $profile.carClub)
                    editorField("Show Class", text: $profile.showClass)
                }

                Section("Specs") {
                    editorField("Engine", text: $profile.engine)
                    editorField("Transmission", text: $profile.transmission)
                    editorField("Modifications", text: $profile.modifications, axis: .vertical)
                }

                Section {
                    editorField("Story", text: $profile.story, axis: .vertical)
                    editorField("Emergency Contact", text: $profile.emergencyContact)
                } header: {
                    Text("Notes")
                } footer: {
                    Text("Saved only on this device. Avoid storing anything you would not want visible at a show.")
                }
            }
            .navigationTitle("Edit My Car")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        didSave = true
                        onSave()
                        dismiss()
                    }
                }
            }
            .onDisappear {
                if !didSave {
                    onCancel()
                }
            }
        }
    }

    private func editorField(
        _ title: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        axis: Axis = .horizontal
    ) -> some View {
        TextField(title, text: text, axis: axis)
            .keyboardType(keyboardType)
            .textInputAutocapitalization(.words)
            .lineLimit(axis == .vertical ? 3...6 : 1...1)
    }
}

private extension CarProfile {
    var normalized: CarProfile {
        CarProfile(
            nickname: nickname.trimmedForDisplay,
            year: year.trimmedForDisplay,
            make: make.trimmedForDisplay,
            model: model.trimmedForDisplay,
            trim: trim.trimmedForDisplay,
            color: color.trimmedForDisplay,
            plate: plate.trimmedForDisplay,
            hometown: hometown.trimmedForDisplay,
            carClub: carClub.trimmedForDisplay,
            showClass: showClass.trimmedForDisplay,
            engine: engine.trimmedForDisplay,
            transmission: transmission.trimmedForDisplay,
            modifications: modifications.trimmedForDisplay,
            story: story.trimmedForDisplay,
            emergencyContact: emergencyContact.trimmedForDisplay
        )
    }
}

private struct QRCodeImage: View {
    let payload: String

    private static let context = CIContext()
    private static let filter = CIFilter.qrCodeGenerator()

    var body: some View {
        if let image = makeImage() {
            Image(uiImage: image)
                .interpolation(.none)
                .resizable()
                .scaledToFit()
        } else {
            Image(systemName: "qrcode")
                .resizable()
                .scaledToFit()
                // Callers place this on a white fill, which stays white on dark.
                .foregroundStyle(AppTheme.brandRedDark)
        }
    }

    private func makeImage() -> UIImage? {
        let filter = Self.filter
        filter.message = Data(payload.utf8)
        filter.correctionLevel = "M"

        guard let outputImage = filter.outputImage else { return nil }
        let scaledImage = outputImage.transformed(by: CGAffineTransform(scaleX: 12, y: 12))
        guard let cgImage = Self.context.createCGImage(scaledImage, from: scaledImage.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}

private extension String {
    var trimmedForDisplay: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

struct EventDetailView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @AppStorage("lics.accentMode") private var accentModeRaw = AppAccentMode.show.rawValue
    @State private var detailAlertMessage = ""
    @State private var isShowingDetailAlert = false
    let event: Event

    /// The chosen accent, brightened if it can't be read on the card behind it.
    private var saveTint: Color {
        AppTheme.selectionTint(for: (AppAccentMode(rawValue: accentModeRaw) ?? .show).color)
    }

    private var saveInk: Color {
        AppTheme.onSelectionColor(for: (AppAccentMode(rawValue: accentModeRaw) ?? .show).color)
    }

    var body: some View {
        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)
            let horizontalPadding = LayoutGuide.horizontalPadding(for: proxy.size.width)
            let cardPadding = LayoutGuide.cardPadding(for: proxy.size.width, dynamicTypeSize: dynamicTypeSize)

            ZStack {
                AppTheme.pageGradient(for: colorScheme)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        if !event.galleryPhotoURLs.isEmpty {
                            EventPhotoGallery(photoURLs: event.galleryPhotoURLs)
                        } else {
                            EventPlaceholderBanner(height: LayoutGuide.galleryHeight(for: proxy.size.width))
                        }
                        detailHeader(isCompactLayout: isCompactLayout, cardPadding: cardPadding)
                        actionButtons(isCompactLayout: isCompactLayout, availableWidth: proxy.size.width)
                        infoCards
                        NativeAdCard(slot: "details")
                    }
                    .claimsNativeAd("details")
                    .padding(.horizontal, horizontalPadding)
                    .padding(.top, max(12, proxy.safeAreaInsets.top * 0.15))
                    .padding(.bottom, proxy.safeAreaInsets.bottom + 88)
                }
                .scrollDismissesKeyboard(.immediately)
            }
            .navigationTitle("Event Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .alert("Event Update", isPresented: $isShowingDetailAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(detailAlertMessage)
            }
        }
    }

    private func detailHeader(isCompactLayout: Bool, cardPadding: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Group {
                if isCompactLayout {
                    VStack(alignment: .leading, spacing: 12) {
                        Label(event.type.rawValue, systemImage: event.type.symbol)
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(AppTheme.brandRedSoft))

                        Button {
                            store.toggleFavorite(event)
                        } label: {
                            Label(
                                store.isFavorite(event) ? "Saved" : "Save",
                                systemImage: store.isFavorite(event) ? "heart.fill" : "heart"
                            )
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(saveTint)
                        .foregroundStyle(saveInk)
                        .controlSize(.regular)
                        .accessibilityHint(store.isFavorite(event) ? "Removes this event from favorites" : "Adds this event to favorites")
                    }
                } else {
                    HStack(alignment: .top) {
                        Label(event.type.rawValue, systemImage: event.type.symbol)
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(1)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(AppTheme.brandRedSoft))

                        Spacer(minLength: 8)

                        Button {
                            store.toggleFavorite(event)
                        } label: {
                            Label(
                                store.isFavorite(event) ? "Saved" : "Save",
                                systemImage: store.isFavorite(event) ? "heart.fill" : "heart"
                            )
                            .lineLimit(1)
                            .fixedSize(horizontal: true, vertical: false)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(saveTint)
                        .foregroundStyle(saveInk)
                        .controlSize(.regular)
                        .layoutPriority(1)
                        .accessibilityHint(store.isFavorite(event) ? "Removes this event from favorites" : "Adds this event to favorites")
                    }
                }
            }

            Text(event.title)
                .font(.title.weight(.bold))
                .accessibilityAddTraits(.isHeader)

            VStack(alignment: .leading, spacing: 8) {
                Label(event.dateDisplay(), systemImage: "calendar")
                if let hoursDisplay = event.hoursDisplay {
                    Label(hoursDisplay, systemImage: "clock")
                }
                if let rainDateDisplay = event.rainDateDisplay {
                    Label("Rain date: \(rainDateDisplay)", systemImage: "cloud.rain")
                }
                Label(event.venue, systemImage: "mappin.and.ellipse")
                if !event.fullAddress.isEmpty {
                    Text(event.fullAddress)
                        .foregroundStyle(.secondary)
                }
            }
            .font(.body)
        }
        .padding(cardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(AppTheme.brandRedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
    }

    private func actionButtons(isCompactLayout: Bool, availableWidth: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Actions")
                .font(.headline)

            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: isCompactLayout ? max(availableWidth - 32, 132) : 150), spacing: 12)],
                spacing: 12
            ) {
                ActionTile(title: "Maps", systemImage: "map.fill") {
                    openMaps(for: event)
                }
                ActionTile(title: "Calendar", systemImage: "calendar.badge.plus") {
                    Task {
                        await addEventToCalendar()
                    }
                }
                ActionTile(title: "Copy Address", systemImage: "document.on.doc") {
                    copyAddress()
                }
                ActionTile(title: "Website", systemImage: "safari.fill") {
                    openURLString(event.websiteURL)
                }
                // Only offered when there is something to open — most listings give
                // no email, and a tile that silently does nothing reads as broken.
                if !event.contactEmail.isEmpty {
                    ActionTile(title: "Email", systemImage: "envelope.fill") {
                        openURLString("mailto:\(event.contactEmail)")
                    }
                }
                if !event.contactPhone.isEmpty {
                    ActionTile(title: "Call", systemImage: "phone.fill") {
                        openURLString("tel:\(event.contactPhone)")
                    }
                }
                // Renders the same label and surface as ActionTile so Share doesn't
                // read as a different kind of control sitting in the same grid.
                ShareLink(item: shareText) {
                    ActionTileLabel(title: "Share", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(.plain)
                .actionTileSurface()
            }
        }
    }

    private var infoCards: some View {
        VStack(spacing: 12) {
            DetailInfoCard(title: "Event Info", systemImage: "info.circle") {
                detailRow("Entry fee", value: event.entryFee)
                detailRow("Show car fee", value: event.showCarFee)
                detailRow("Vendors", value: event.hasVendors ? "Yes" : "No")
                detailRow("Weather", value: event.weatherSummary)
                detailRow("Forecast details", value: event.weatherDetail ?? "", showDivider: false)
            }

            DetailInfoCard(title: "Contact", systemImage: "person.crop.circle") {
                detailRow("Contact", value: event.contactName)
                detailRow("Email", value: event.contactEmail)
                detailRow("Phone", value: event.contactPhoneDisplay, showDivider: false)
            }

            if !event.notes.isEmpty {
                DetailInfoCard(title: "Notes", systemImage: "note.text") {
                    Text(event.notes)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    @ViewBuilder
    private func detailRow(_ label: String, value: String, showDivider: Bool = true) -> some View {
        if !value.isEmpty {
            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.body)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if showDivider {
                Divider()
            }
        }
    }

    private func openMaps(for event: Event) {
        let query = event.fullAddress.isEmpty ? event.venue : event.fullAddress
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        openURLString("http://maps.apple.com/?q=\(encoded)")
    }

    private func copyAddress() {
        let address = event.fullAddress.isEmpty ? event.venue : event.fullAddress
        guard !address.isEmpty else {
            presentDetailAlert("No address is available for this event yet.")
            return
        }

        UIPasteboard.general.string = address
        presentDetailAlert("The event address has been copied.")
    }

    private func openURLString(_ string: String) {
        guard let url = URL(string: string), UIApplication.shared.canOpenURL(url) else { return }
        UIApplication.shared.open(url)
    }

    private func presentDetailAlert(_ message: String) {
        detailAlertMessage = message
        isShowingDetailAlert = true
    }

    private func addEventToCalendar() async {
        do {
            try await EventCalendarService.add(event)
            presentDetailAlert("The event was added to your calendar.")
        } catch {
            presentDetailAlert(error.localizedDescription)
        }
    }

    private var shareText: String {
        var lines = [
            event.title,
            "\(event.type.rawValue) on \(event.dateDisplay())",
            event.venue
        ]

        if let hoursDisplay = event.hoursDisplay {
            lines.insert(hoursDisplay, at: 2)
        }

        if !event.fullAddress.isEmpty {
            lines.append(event.fullAddress)
        }

        if !event.websiteURL.isEmpty {
            lines.append(event.websiteURL)
        }

        return lines.joined(separator: "\n")
    }
}

private enum EventCalendarError: LocalizedError {
    case accessDenied
    case unavailable

    var errorDescription: String? {
        switch self {
        case .accessDenied:
            return "Calendar access was denied. You can enable it in Settings if you'd like to save events."
        case .unavailable:
            return "A calendar could not be found for this device right now."
        }
    }
}

private enum EventCalendarService {
    static var authorizationStatus: EKAuthorizationStatus {
        EKEventStore.authorizationStatus(for: .event)
    }

    static func requestAccess() async throws -> Bool {
        let store = EKEventStore()
        return try await store.requestFullAccessToEvents()
    }

    static func add(_ event: Event) async throws {
        let store = EKEventStore()
        let granted = try await requestAccess()
        guard granted else { throw EventCalendarError.accessDenied }
        guard let calendar = store.defaultCalendarForNewEvents else { throw EventCalendarError.unavailable }

        let calendarEvent = EKEvent(eventStore: store)
        calendarEvent.calendar = calendar
        calendarEvent.title = event.title
        calendarEvent.startDate = event.date
        calendarEvent.endDate = event.date.addingTimeInterval(2 * 60 * 60)
        calendarEvent.location = event.fullAddress.isEmpty ? event.venue : event.fullAddress

        var notes: [String] = []
        if !event.venue.isEmpty {
            notes.append("Venue: \(event.venue)")
        }
        if let hoursDisplay = event.hoursDisplay {
            notes.append("Hours: \(hoursDisplay)")
        }
        if !event.notes.isEmpty {
            notes.append(event.notes)
        }
        if !event.contactName.isEmpty {
            notes.append("Contact: \(event.contactName)")
        }
        if !event.contactPhone.isEmpty {
            notes.append("Phone: \(event.contactPhone)")
        }
        if !event.contactEmail.isEmpty {
            notes.append("Email: \(event.contactEmail)")
        }
        calendarEvent.notes = notes.joined(separator: "\n")

        if let url = URL(string: event.websiteURL), !event.websiteURL.isEmpty {
            calendarEvent.url = url
        }

        try store.save(calendarEvent, span: .thisEvent)
    }
}

struct SubmitEventView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.openURL) private var openURL

    var body: some View {
        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)

            NavigationStack {
                ZStack {
                    AppTheme.pageGradient(for: colorScheme)
                        .ignoresSafeArea()

                    Form {
                        Section {
                            submissionIntroCard
                                .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))
                                .listRowBackground(Color.clear)
                        }

                        Section("Submit Event") {
                            Button {
                                openURL(AppLinks.eventIntakeForm)
                            } label: {
                                ViewThatFits(in: .horizontal) {
                                    Label("Open Event Intake Form", systemImage: "safari.fill")
                                        .labelStyle(.titleAndIcon)
                                    Label("Open Form", systemImage: "safari.fill")
                                        .labelStyle(.titleAndIcon)
                                }
                                .font(.headline)
                                .frame(maxWidth: .infinity, alignment: isCompactLayout ? .center : .leading)
                            }
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)

                            Link(destination: AppLinks.eventIntakeForm) {
                                Label("Open in browser", systemImage: "arrow.up.forward.app")
                                    .font(.subheadline.weight(.semibold))
                            }

                            Text("The intake form collects event details, location, organizer contact info, fees, rain plans, vendor details, notes, and flyer links.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }

                        Section("What Happens Next") {
                            Label("Submissions are reviewed before they are added to the public event calendar.", systemImage: "checkmark.seal.fill")
                                .foregroundStyle(AppTheme.ink)
                            Label("Approved events appear in the app for the community to discover.", systemImage: "calendar")
                                .foregroundStyle(AppTheme.ink)
                            Text("Use the event submission form to send a new listing for review.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 18)
                }
                .navigationTitle("Add Event")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private var submissionIntroCard: some View {
        HStack(alignment: .top, spacing: dynamicTypeSize.isAccessibilitySize ? 12 : 14) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [AppTheme.brandRed, AppTheme.brandGold],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Image(systemName: "square.and.pencil")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(.white)
            }
            .frame(width: 42, height: 42)

            VStack(alignment: .leading, spacing: 6) {
                Text("New Event".uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.accentInk)

                Text("Add a Long Island car event")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(AppTheme.ink)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Send in a car show, cruise night, swap meet, cars and coffee, or meetup for calendar review.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.82), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 12, y: 6)
    }
}

struct SettingsAboutView: View {
    @EnvironmentObject private var store: EventStore
    @AppStorage("lics.appearanceMode") private var appearanceModeRaw = AppearanceMode.system.rawValue
    @AppStorage("lics.textSizeMode") private var textSizeModeRaw = AppTextSizeMode.system.rawValue
    @AppStorage("lics.accentMode") private var accentModeRaw = AppAccentMode.show.rawValue
    @AppStorage("lics.fontMode") private var fontModeRaw = AppFontMode.system.rawValue
    @AppStorage("lics.increasedContrast") private var increasedContrast = false
    @AppStorage("lics.reduceAppMotion") private var reduceAppMotion = false
    @AppStorage("lics.comfortableLayout") private var comfortableLayout = false
    @AppStorage("lics.colorblindMode") private var colorblindModeRaw = ColorblindMode.none.rawValue
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityDifferentiateWithoutColor) private var noColorOnly
    @Environment(\.openURL) private var openURL
    @StateObject private var permissionsStore = DevicePermissionsStore()
    @ObservedObject private var adConsentManager = AdConsentManager.shared

    private var appearanceMode: AppearanceMode {
        get { AppearanceMode(rawValue: appearanceModeRaw) ?? .system }
        nonmutating set { appearanceModeRaw = newValue.rawValue }
    }

    private var textSizeMode: AppTextSizeMode {
        get { AppTextSizeMode(rawValue: textSizeModeRaw) ?? .system }
        nonmutating set { textSizeModeRaw = newValue.rawValue }
    }

    private var accentMode: AppAccentMode {
        get { AppAccentMode(rawValue: accentModeRaw) ?? .show }
        nonmutating set { accentModeRaw = newValue.rawValue }
    }

    private var fontMode: AppFontMode {
        get { AppFontMode(rawValue: fontModeRaw) ?? .system }
        nonmutating set { fontModeRaw = newValue.rawValue }
    }

    private var colorblindMode: ColorblindMode {
        get { ColorblindMode(rawValue: colorblindModeRaw) ?? .none }
        nonmutating set { colorblindModeRaw = newValue.rawValue }
    }

    var body: some View {
        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)

            NavigationStack {
                ZStack {
                    AppTheme.pageGradient(for: colorScheme)
                        .ignoresSafeArea()

                    List {
                        Section {
                            VStack(alignment: .leading, spacing: 16) {
                                ScreenIntroCard(
                                    eyebrow: "Control Center",
                                    title: "Settings",
                                    message: "Manage appearance, device access, offers, and support links. This app was born and coded by hand on Long Island.",
                                    systemImage: "gearshape.fill"
                                )

                                LazyVGrid(columns: [GridItem(.adaptive(minimum: isCompactLayout ? 104 : 120), spacing: 12)], spacing: 12) {
                                    MetricTile(title: "Favorites", value: "\(store.favorites.count)", subtitle: "Saved", systemImage: "heart.fill")
                                    MetricTile(title: "Events", value: "\(store.events.count)", subtitle: "Loaded", systemImage: "calendar")
                                }
                            }
                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                            .listRowBackground(Color.clear)
                        }

                        // ── APPEARANCE ─────────────────────────────────────
                        Section("Appearance") {
                            Picker("Color Mode", selection: Binding(
                                get: { appearanceMode },
                                set: { appearanceMode = $0 }
                            )) {
                                ForEach(AppearanceMode.allCases) { mode in
                                    Text(mode.title).tag(mode)
                                }
                            }
                            .pickerStyle(.segmented)
                        }

                        // ── COLORS ──────────────────────────────────────────
                        Section {
                            // Brand presets
                            let brandModes = AppAccentMode.allCases.filter { !$0.isColorblindSafe }
                            let cbModes    = AppAccentMode.allCases.filter {  $0.isColorblindSafe }

                            VStack(alignment: .leading, spacing: 12) {
                                Text("Brand Colors")
                                    .font(.footnote.weight(.semibold))
                                    .foregroundStyle(.secondary)
                                    .textCase(.uppercase)
                                    .kerning(0.6)

                                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4), spacing: 14) {
                                    ForEach(brandModes) { mode in
                                        colorSwatch(mode: mode)
                                    }
                                }

                                Text("Colorblind-Safe")
                                    .font(.footnote.weight(.semibold))
                                    .foregroundStyle(.secondary)
                                    .textCase(.uppercase)
                                    .kerning(0.6)
                                    .padding(.top, 6)

                                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4), spacing: 14) {
                                    ForEach(cbModes) { mode in
                                        colorSwatch(mode: mode)
                                    }
                                }
                            }
                            .listRowInsets(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                        } header: {
                            Text("Accent Color")
                        } footer: {
                            Text(accentMode.subtitle)
                        }

                        // ── FONT ────────────────────────────────────────────
                        Section {
                            ForEach(AppFontMode.allCases) { mode in
                                Button {
                                    fontMode = mode
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(mode.title)
                                                .fontDesign(mode.fontDesign)
                                                .foregroundStyle(AppTheme.ink)
                                            Text(mode.subtitle)
                                                .font(.footnote)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        if fontMode == mode {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundStyle(AppTheme.brandGold)
                                        }
                                    }
                                }
                                .buttonStyle(.plain)
                                .accessibilityValue(fontMode == mode ? "Selected" : "")
                            }
                        } header: {
                            Text("Font")
                        }

                        // ── COLORBLIND SIMULATION ───────────────────────────
                        Section {
                            ForEach(ColorblindMode.allCases) { mode in
                                Button {
                                    colorblindMode = mode
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(mode.title)
                                                .foregroundStyle(AppTheme.ink)
                                            Text(mode.subtitle)
                                                .font(.footnote)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        if colorblindMode == mode {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundStyle(AppTheme.brandGold)
                                        }
                                    }
                                }
                                .buttonStyle(.plain)
                                .accessibilityValue(colorblindMode == mode ? "Selected" : "")
                            }
                        } header: {
                            Text("Colorblind Filter")
                        } footer: {
                            Text("Applies a colour filter across the whole app to simulate or compensate for colour vision deficiency. Choose an Accent Color from the Colorblind-Safe palette when using a filter.")
                        }

                        // ── ACCESSIBILITY ───────────────────────────────────
                        Section("Accessibility") {
                            Picker("App Text Size", selection: Binding(
                                get: { textSizeMode },
                                set: { textSizeMode = $0 }
                            )) {
                                ForEach(AppTextSizeMode.allCases) { mode in
                                    Text(mode.title).tag(mode)
                                }
                            }

                            Text(textSizeMode.subtitle)
                                .font(.footnote)
                                .foregroundStyle(.secondary)

                            Toggle("Increase Contrast", isOn: $increasedContrast)
                            Toggle("Reduce App Motion", isOn: $reduceAppMotion)
                            Toggle("Comfortable Layout", isOn: $comfortableLayout)

                            LabeledContent("System Dynamic Type") {
                                Text(dynamicTypeSize.isAccessibilitySize ? "Accessibility" : "Standard")
                            }
                            LabeledContent("System Reduce Motion") {
                                Text(reduceMotion ? "On" : "Off")
                            }
                            LabeledContent("Differentiate Without Color") {
                                Text(noColorOnly ? "On" : "Off")
                            }

                            NavigationLink {
                                DevicePermissionsView()
                                    .environmentObject(permissionsStore)
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Device Permissions")
                                        .foregroundStyle(AppTheme.ink)
                                    Text(permissionsSummary)
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }

                            Button(role: .destructive) {
                                resetThemeAndAccessibility()
                            } label: {
                                Label("Reset All Appearance & Accessibility", systemImage: "arrow.counterclockwise")
                            }
                        }

                        Section("App Snapshot") {
                            LabeledContent("Saved favorites") {
                                Text("\(store.favorites.count)")
                            }
                            LabeledContent("Loaded events") {
                                Text("\(store.events.count)")
                            }
                        }

                        Section("Long Island Car Show") {
                            Button {
                                openURL(AppLinks.website)
                            } label: {
                                Label("Visit Official Website", systemImage: "safari")
                            }

                            Button {
                                openURL(AppLinks.developmentSupport)
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Label("Support App Development", systemImage: "heart.circle.fill")
                                    Text("Opens a page of paid links. We may earn a reward if you use them.")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }

                            NavigationLink {
                                CarClubDirectoryView()
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Label("Car Club Directory", systemImage: "person.3.fill")
                                    Text("Explore local clubs, specialty groups, and Vanderbilt Cup history.")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }

                            Button {
                                openURL(AppLinks.googleCalendarEmbed)
                            } label: {
                                Label("Open Event Calendar", systemImage: "calendar")
                            }

                            Button {
                                openURL(AppLinks.longIslandCarClubCouncilCalendar)
                            } label: {
                                Label("View 2026 Calendar PDF", systemImage: "doc.richtext")
                            }

                        }

                        Section("Deals") {
                            NavigationLink {
                                PartnerOffersView()
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Label("Deals & Savings", systemImage: "tag.fill")
                                    Text("Fuel, gear, apparel, and referral links.")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }

                        Section("Advocacy") {
                            NavigationLink {
                                AutomotiveAdvocacyView()
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Label("Automotive Policy & Rights", systemImage: "megaphone.fill")
                                    Text("Manufacturing, fuel economy, gas pricing, repair choice, and insurance repair rights.")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }

                        Section("Privacy") {
                            if adConsentManager.privacyOptionsRequired {
                                Button {
                                    Task { await adConsentManager.presentPrivacyOptions() }
                                } label: {
                                    Label("Privacy & Ad Choices", systemImage: "hand.raised.fill")
                                }
                            }
                        }

                        Section("App Info") {
                            Label("Born and coded by hand on Long Island. Not endorsed or authorized any one club, organization or association. ", systemImage: "hammer.fill")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(AppTheme.accentInk)

                            Text("Visit longislandcarclubs.org for local clubs, upcoming events, and the current Long Island Car Club Council calendar.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                            DeveloperPlacementCard().padding(.top, 8)
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 82)
                }
                .navigationTitle("Settings")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .task {
                    await permissionsStore.refresh()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private var permissionsSummary: String {
        let allowedCount = DevicePermissionKind.allCases.filter {
            permissionsStore.state(for: $0).status == .allowed
        }.count
        return "\(allowedCount) of \(DevicePermissionKind.allCases.count) permissions currently allowed."
    }

    private func resetThemeAndAccessibility() {
        appearanceMode = .system
        textSizeMode = .system
        accentMode = .show
        fontMode = .system
        colorblindMode = .none
        increasedContrast = false
        reduceAppMotion = false
        comfortableLayout = false
    }

    private func swatchLabel(for mode: AppAccentMode) -> String {
        switch mode {
        case .show:     return "Green"
        case .gold:     return "Gold"
        case .blue:     return "Blue"
        case .green:    return "Cruise"
        case .red:      return "Red"
        case .orange:   return "Orange"
        case .purple:   return "Purple"
        case .teal:     return "Teal"
        case .pink:     return "Pink"
        case .graphite: return "Graphite"
        case .white:    return "White"
        case .black:    return "Black"
        case .cbBlue:   return "CB Blue"
        case .cbOrange: return "CB Orange"
        case .cbPurple: return "CB Purple"
        case .highVis:  return "Hi-Vis"
        }
    }

    @ViewBuilder
    private func colorSwatch(mode: AppAccentMode) -> some View {
        let isSelected = accentMode == mode
        Button {
            accentMode = mode
        } label: {
            VStack(spacing: 5) {
                ZStack {
                    Circle()
                        .fill(mode.color)
                        .frame(width: 44, height: 44)
                        .shadow(color: mode.color.opacity(0.45), radius: 5, y: 2)
                        .overlay {
                            Circle()
                                .stroke(AppTheme.ink.opacity(mode == .white ? 0.35 : 0.12), lineWidth: mode == .white ? 1.5 : 1)
                        }

                    if isSelected {
                        Circle()
                            .stroke(Color.primary.opacity(0.8), lineWidth: 3)
                            .frame(width: 44, height: 44)
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .black))
                            .foregroundStyle(mode.selectionMarkColor)
                    }
                }

                Text(swatchLabel(for: mode))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(isSelected ? AppTheme.ink : .secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .multilineTextAlignment(.center)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(mode.title + (isSelected ? ", selected" : ""))
    }
}

struct DevicePermissionsView: View {
    @EnvironmentObject private var permissionsStore: DevicePermissionsStore
    @Environment(\.openURL) private var openURL
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        List {
            Section("Permission Center") {
                ScreenIntroCard(
                    eyebrow: "Privacy",
                    title: "Permission Center",
                    message: "Review the device access this app uses. You can request access here, then jump to the Settings app if a permission was previously denied.",
                    systemImage: "hand.raised.fill"
                )
                .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                .listRowBackground(Color.clear)
            }

            Section("Device Access") {
                ForEach(DevicePermissionKind.allCases) { kind in
                    let state = permissionsStore.state(for: kind)
                    PermissionStatusRow(
                        state: state,
                        onAction: {
                            await handleAction(for: state)
                        }
                    )
                }
            }
        }
        .navigationTitle("Permissions")
        .task {
            await permissionsStore.refresh()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                Task { await permissionsStore.refresh() }
            }
        }
        .refreshable {
            await permissionsStore.refresh()
        }
    }

    @MainActor
    private func handleAction(for state: DevicePermissionState) async {
        switch state.status {
        case .notDetermined:
            await permissionsStore.request(state.kind)
        case .allowed, .denied, .limited:
            guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
            openURL(url)
        case .unavailable:
            await permissionsStore.refresh()
        }
    }
}

struct CarClubDirectoryView: View {
    @Environment(\.openURL) private var openURL

    private let spotlights: [CarClubSpotlight] = [
        CarClubSpotlight(name: "AACA Regions", detail: "The directory includes Greater New York, Peconic Bay, and Vanderbilt Cup Region AACA listings.", systemImage: "rosette"),
        CarClubSpotlight(name: "Family & Cruise Clubs", detail: "Groups such as Back In Time Cruisers, Street Cruisers LI, and Still Cruisin' emphasize local meets, cruise nights, and family-friendly participation.", systemImage: "figure.2.and.child.holdinghands"),
        CarClubSpotlight(name: "Marque Clubs", detail: "Cadillac-LaSalle, Corvette, Ford V-8, Buick, Camaro, Studebaker, Thunderbird, Volkswagen, Volvo, and other specialty groups help owners share knowledge.", systemImage: "car.side.fill"),
        CarClubSpotlight(name: "Heritage Groups", detail: "Bridgehampton Racing Heritage Group and Long Island Motor Parkway listings connect today's shows with Long Island's early racing history.", systemImage: "flag.checkered"),
        CarClubSpotlight(name: "Charity & Community Shows", detail: "Several clubs describe car shows, parades, community days, and fundraisers as part of their regular activity.", systemImage: "heart.fill")
    ]

    private let categories = [
        "AACA", "Cadillac & LaSalle", "Classic Cars", "Corvette", "Custom Cars", "Ford", "Historical Societies", "Hot Rod", "Long Island Motor Parkway", "Miata", "Mopar", "Muscle Cars", "Mustang", "Sports Cars", "Trucks", "Volkswagen"
    ]

    var body: some View {
        List {
            Section {
                ScreenIntroCard(
                    eyebrow: "Community",
                    title: "Long Island Car Clubs",
                    message: "VanderbiltCupRaces.com maintains a broad directory of local clubs, marque groups, heritage organizations, and cruise communities.",
                    systemImage: "person.3.fill"
                )
                .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                .listRowBackground(Color.clear)
            } footer: {
                Text("Directory details can change. Open the source page for current contacts, meeting locations, and membership notes.")
            }

            Section("What You Can Find") {
                ForEach(spotlights) { spotlight in
                    CarClubSpotlightRow(spotlight: spotlight)
                }
            }

            Section {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 130), spacing: 8)], alignment: .leading, spacing: 8) {
                    ForEach(categories, id: \.self) { category in
                        Pill(text: category, systemImage: "tag.fill")
                    }
                }
                .padding(.vertical, 4)
            } header: {
                Text("Directory Types")
            } footer: {
                Text("The full source directory includes more types, including Alfa Romeo, Austin-Healey, Buick, Chevrolet, Jaguar, Lincoln, MG, Mercedes-Benz, Military, Mini Cooper, Oldsmobile, Packard, Plymouth, Pontiac & Oakland, Porsche, Studebaker, Taxis & Checker, Triumph, and Volvo.")
            }

            Section("Vanderbilt Cup History") {
                Text("The site frames Long Island's club scene alongside the Vanderbilt Cup Races, held on Long Island from 1904 to 1910, and the Long Island Motor Parkway story.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Section {
                Button {
                    openURL(AppLinks.vanderbiltCarClubs)
                } label: {
                    Label("Open Vanderbilt Cup Car Clubs", systemImage: "safari")
                }

                Button {
                    openURL(AppLinks.website)
                } label: {
                    Label("Open Long Island Car Club Council", systemImage: "link")
                }
            } footer: {
                Text("Clubs can request a complimentary VanderbiltCupRaces.com page through the source directory.")
            }
        }
        .navigationTitle("Car Clubs")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(AppTheme.warmPaper)
    }
}

private struct CarClubSpotlight: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let systemImage: String
}

private struct CarClubSpotlightRow: View {
    let spotlight: CarClubSpotlight

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: spotlight.systemImage)
                .font(.headline)
                .foregroundStyle(AppTheme.accentInk)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 4) {
                Text(spotlight.name)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ink)

                Text(spotlight.detail)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.vertical, 4)
    }
}

struct AutomotiveAdvocacyView: View {
    @Environment(\.openURL) private var openURL

    private let topics: [AdvocacyTopic] = [
        AdvocacyTopic(
            title: "Domestic Auto Manufacturing",
            summary: "Vehicle production supports factory jobs, supplier networks, logistics, engineering, repair, retail, and local tax bases.",
            whyItMatters: "When more value is built close to home, communities can benefit from skilled work, shorter supply chains, and more resilient parts availability.",
            action: "Look at assembly location, parts content, long-term serviceability, and local supplier footprint when comparing vehicles.",
            systemImage: "building.2.fill",
            sourceTitle: "BLS Automotive Industry Data",
            sourceURL: AppLinks.blsAutomotiveIndustry
        ),
        AdvocacyTopic(
            title: "CAFE Standards",
            summary: "Corporate Average Fuel Economy standards are federal rules that set fleet fuel-economy requirements for automakers.",
            whyItMatters: "Fuel economy can reduce operating costs and fuel use, but rule design also affects vehicle cost, model mix, compliance credits, and manufacturing decisions.",
            action: "Follow NHTSA rulemaking and ask for standards that balance affordability, safety, energy use, and domestic production capacity.",
            systemImage: "gauge.with.dots.needle.67percent",
            sourceTitle: "NHTSA CAFE",
            sourceURL: AppLinks.nhtsaCAFE,
            secondarySourceTitle: "CAFE Public Information Center",
            secondarySourceURL: AppLinks.nhtsaCAFEPIC
        ),
        AdvocacyTopic(
            title: "Gas Zone Pricing",
            summary: "Zone pricing is the practice of setting wholesale gasoline prices differently across geographic areas.",
            whyItMatters: "Local gas prices can reflect taxes, rent, transport cost, competition, demand, and wholesale pricing practices. Drivers benefit from transparency and competition.",
            action: "Compare posted prices, watch cash-versus-credit terms, report suspected price gouging, and support transparency around wholesale pricing.",
            systemImage: "fuelpump.fill",
            sourceTitle: "NY Gas Savings Tips",
            sourceURL: AppLinks.nyGasSavings,
            secondarySourceTitle: "NY Gas Price Gouging Alert",
            secondarySourceURL: AppLinks.nyGasPriceGouging
        ),
        AdvocacyTopic(
            title: "Right to Repair",
            summary: "Consumers should be able to choose qualified independent repair, use third-party parts, and access fair service options.",
            whyItMatters: "Repair choice can reduce ownership costs, preserve older vehicles, support local shops, and keep specialty cars maintainable.",
            action: "Keep repair records, ask for written warranty terms, and support policies that preserve access to diagnostics, parts, and service information.",
            systemImage: "wrench.and.screwdriver.fill",
            sourceTitle: "FTC Right-to-Repair Actions",
            sourceURL: AppLinks.ftcRightToRepair
        ),
        AdvocacyTopic(
            title: "NY Insurance Law Section 2610",
            summary: "For collision or comprehensive claims, New York law says an insurer cannot require repairs at a particular shop.",
            whyItMatters: "Shop choice helps drivers work with repairers they trust and protects independent collision shops from steering pressure.",
            action: "If you have a covered claim, read the estimate disclosure and remember that you have the right to choose the repair shop.",
            systemImage: "checkmark.shield.fill",
            sourceTitle: "NY Insurance Law § 2610",
            sourceURL: AppLinks.nyInsuranceLaw2610
        ),
        AdvocacyTopic(
            title: "Safe Motorsports & Gatherings",
            summary: "Long Island enthusiasts have long argued for a sanctioned drag strip or motorsports venue as a safer outlet than public-road racing.",
            whyItMatters: "A legal venue can support safety crews, tech inspection, timing, spectator control, and local economic activity. Public roads cannot provide those protections.",
            action: "Keep speed contests off public roads, respect permits and property rules, leave cleanly, avoid revving or burnouts near bystanders, and treat residents, police, organizers, and other drivers with respect.",
            systemImage: "flag.checkered.2.crossed",
            sourceTitle: "Long Island Drag Strip Coverage",
            sourceURL: AppLinks.longIslandDragStripCoverage,
            secondarySourceTitle: "NY Speed Contest Law",
            secondarySourceURL: AppLinks.nySpeedContestLaw
        )
    ]

    var body: some View {
        List {
            Section {
                ScreenIntroCard(
                    eyebrow: "Advocacy",
                    title: "Automotive Policy & Rights",
                    message: "Plain-language notes for drivers who care about manufacturing, fuel costs, repair access, and insurance repair choice.",
                    systemImage: "megaphone.fill"
                )
                .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                .listRowBackground(Color.clear)
            } footer: {
                Text("This section is educational and not legal advice. Laws, standards, and enforcement priorities can change.")
            }

            ForEach(topics) { topic in
                Section {
                    AdvocacyTopicCard(topic: topic) { url in
                        openURL(url)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .listRowBackground(Color.clear)
                }
            }
        }
        .navigationTitle("Advocacy")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(AppTheme.warmPaper)
    }
}

private struct AdvocacyTopic: Identifiable {
    let id = UUID()
    let title: String
    let summary: String
    let whyItMatters: String
    let action: String
    let systemImage: String
    let sourceTitle: String
    let sourceURL: URL
    var secondarySourceTitle: String?
    var secondarySourceURL: URL?
}

private struct AdvocacyTopicCard: View {
    let topic: AdvocacyTopic
    let openURL: (URL) -> Void
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label(topic.title, systemImage: topic.systemImage)
                .font(.headline)
                .foregroundStyle(AppTheme.ink)

            VStack(alignment: .leading, spacing: 10) {
                policyText(label: "What it means", text: topic.summary)
                policyText(label: "Why it matters", text: topic.whyItMatters)
                policyText(label: "Driver action", text: topic.action)
            }

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 10) {
                    sourceButtons
                }

                VStack(alignment: .leading, spacing: 10) {
                    sourceButtons
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.elevatedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 12, y: 6)
    }

    private func policyText(label: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label.uppercased())
                .font(.caption.weight(.bold))
                .foregroundStyle(AppTheme.accentInk)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    @ViewBuilder
    private var sourceButtons: some View {
        Button {
            openURL(topic.sourceURL)
        } label: {
            Label(topic.sourceTitle, systemImage: "safari")
        }
        .buttonStyle(.bordered)
        .controlSize(.small)

        if let title = topic.secondarySourceTitle, let url = topic.secondarySourceURL {
            Button {
                openURL(url)
            } label: {
                Label(title, systemImage: "safari")
            }
            .buttonStyle(.bordered)
            .controlSize(.small)
        }
    }
}

struct PartnerOffersView: View {
    @Environment(\.openURL) private var openURL
    @State private var copiedCode: String?

    private let offers = PartnerOffer.all

    private var categories: [OfferCategory] {
        OfferCategory.allCases.filter { category in
            offers.contains { $0.category == category }
        }
    }

    var body: some View {
        List {
            Section {
                ScreenIntroCard(
                    eyebrow: "Deals",
                    title: "Deals & Savings",
                    message: "Optional links for fuel, gear, apparel, and referrals. Codes are shown up front when one is available.",
                    systemImage: "tag.fill"
                )
                .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                .listRowBackground(Color.clear)
            }

            ForEach(categories) { category in
                Section {
                    ForEach(offers.filter { $0.category == category }) { offer in
                        Button {
                            DealAnalytics.logTap(on: offer, in: .dealsScreen)
                            openURL(offer.url)
                        } label: {
                            PartnerOfferRow(offer: offer)
                        }
                        .buttonStyle(.plain)
                        .onAppear {
                            DealAnalytics.logView(of: offer, in: .dealsScreen)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            if let code = offer.code {
                                Button {
                                    UIPasteboard.general.string = code
                                    copiedCode = code
                                    DealAnalytics.logCodeCopy(for: offer)
                                } label: {
                                    Label("Copy Code", systemImage: "doc.on.doc")
                                }

                            }
                        }
                    }
                } header: {
                    Label(category.title, systemImage: category.systemImage)
                } footer: {
                    if category == categories.last {
                        Text("We may earn a reward if you use links marked Paid link. \(PartnerOffer.amazonDisclosure) Offer terms, prices, and availability can change on the partner sites.")
                    }
                }
            }

        }
        .navigationTitle("Deals")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color(red: 0.047, green: 0.122, blue: 0.078), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(AppTheme.warmPaper)
        .alert("Code Copied", isPresented: Binding(
            get: { copiedCode != nil },
            set: { if !$0 { copiedCode = nil } }
        )) {
            Button("OK", role: .cancel) {
                copiedCode = nil
            }
        } message: {
            Text(copiedCode ?? "")
        }
    }
}

enum OfferCategory: String, CaseIterable, Identifiable {
    case fuel
    case gear
    case apparel
    case referrals

    var id: String { rawValue }

    var title: String {
        switch self {
        case .fuel: return "Fuel & Travel"
        case .gear: return "Car Gear"
        case .apparel: return "Apparel"
        case .referrals: return "Referrals"
        }
    }

    var systemImage: String {
        switch self {
        case .fuel: return "fuelpump.fill"
        case .gear: return "wrench.and.screwdriver.fill"
        case .apparel: return "tag.fill"
        case .referrals: return "link"
        }
    }
}

struct PartnerOffer: Identifiable {
    /// Stable name used in Analytics. Changing one splits that deal's history.
    let id: String
    let category: OfferCategory
    let title: String
    let detail: String
    let systemImage: String
    var code: String?
    var isReferral = false
    var disclosure = "We may earn a reward if you use this link."
    let url: URL

    /// Wording the Amazon Associates program requires wherever its links appear.
    static let amazonDisclosure = "As an Amazon Associate I earn from qualifying purchases."

    static let all: [PartnerOffer] = [
        PartnerOffer(id: "upside", category: .fuel, title: "Upside", detail: "Save on gas with referral code \(AppLinks.upsideCode).", systemImage: "fuelpump.fill", code: AppLinks.upsideCode, isReferral: true, url: AppLinks.upsideReferral),
        PartnerOffer(id: "gasbuddy", category: .fuel, title: "GasBuddy", detail: "Compare nearby fuel prices before heading to a show.", systemImage: "gauge.with.dots.needle.50percent", url: AppLinks.gasBuddy),
        PartnerOffer(id: "3w_liners", category: .gear, title: "3W Liners", detail: "Car liner and accessory link for show-day cleanup.", systemImage: "car.fill", isReferral: true, url: AppLinks.threeWLinersReferral),
        PartnerOffer(id: "amazon", category: .gear, title: "Amazon", detail: "General shopping link for detailing supplies, tools, and travel basics.", systemImage: "cart.fill", isReferral: true, disclosure: amazonDisclosure, url: AppLinks.amazon),
        PartnerOffer(id: "comfrt", category: .apparel, title: "Comfrt", detail: "Use discount code KLAIRE10.", systemImage: "tag.fill", code: "KLAIRE10", isReferral: true, url: AppLinks.comfrtDiscount),
        PartnerOffer(id: "tesla", category: .referrals, title: "Tesla", detail: "Tesla referral link.", systemImage: "bolt.car.fill", isReferral: true, url: AppLinks.teslaReferral),
        PartnerOffer(id: "visible", category: .referrals, title: "Visible", detail: "Visible wireless referral link.", systemImage: "antenna.radiowaves.left.and.right", isReferral: true, url: AppLinks.visibleReferral)
    ]

    /// Deals that can appear between events: only the ones that pay.
    static let eventsList = all.filter(\.isReferral)
}

/// A paid deal shown between events, labeled so it can't be mistaken for a show.
private struct DealCard: View {
    let offer: PartnerOffer
    @Environment(\.openURL) private var openURL

    var body: some View {
        Button {
            DealAnalytics.logTap(on: offer, in: .eventsList)
            openURL(offer.url)
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Text("Paid link")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppTheme.accentInk)

                PartnerOfferRow(offer: offer)

                Text(offer.disclosure)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(AppTheme.actionSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(AppTheme.brandRedBorder, lineWidth: 1)
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint("Opens the partner's website or app")
        .onScrollVisibilityChange(threshold: 0.5) { isVisible in
            if isVisible {
                DealAnalytics.logView(of: offer, in: .eventsList)
            }
        }
    }
}

private struct PartnerOfferRow: View {
    let offer: PartnerOffer

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: offer.systemImage)
                .font(.headline)
                .foregroundStyle(AppTheme.accentInk)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 4) {
                Text(offer.title)
                    .font(.headline)
                    .foregroundStyle(AppTheme.ink)

                Text(offer.detail)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        offerBadges
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        offerBadges
                    }
                }
            }

            Spacer(minLength: 8)

            Image(systemName: "arrow.up.forward")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var offerBadges: some View {
        if let code = offer.code {
            Pill(text: "Code: \(code)", systemImage: "doc.on.doc")
        }

        if offer.isReferral {
            Pill(text: "Paid link", systemImage: "link")
        }
    }
}

 private struct PermissionStatusRow: View {
    let state: DevicePermissionState
    let onAction: () async -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: state.kind.systemImage)
                    .font(.title3)
                    .foregroundStyle(state.status.tint)
                    .frame(width: 28)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(state.kind.title)
                            .font(.headline)
                            .foregroundStyle(AppTheme.ink)

                        Spacer(minLength: 8)

                        PermissionStatusPill(status: state.status)
                    }

                    Text(state.detail)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(state.kind.title), \(state.status.title)")
            .accessibilityValue(state.detail)

            Button(state.status.actionTitle) {
                Task {
                    await onAction()
                }
            }
            .buttonStyle(.bordered)
            .controlSize(.small)
        }
        .padding(.vertical, 4)
    }
}

private struct PermissionStatusPill: View {
    let status: DevicePermissionStatus

    var body: some View {
        Text(status.title)
            .font(.caption.weight(.semibold))
            .foregroundStyle(status.tint)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Capsule().fill(status.tint.opacity(0.14)))
    }
}

 struct EventRow: View {
    let event: Event
    let isFavorite: Bool
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let screenWidth = ScreenMetrics.width
        let compact = LayoutGuide.isCompact(width: screenWidth, dynamicTypeSize: dynamicTypeSize)
        let padding = LayoutGuide.cardPadding(for: screenWidth, dynamicTypeSize: dynamicTypeSize)

        VStack(alignment: .leading, spacing: compact ? 10 : 12) {
            if let firstPhotoURL = event.galleryPhotoURLs.first {
                EventPhotoThumbnail(photoURL: firstPhotoURL)
            } else {
                EventPlaceholderBanner(height: compact ? 160 : 190, cornerRadius: 14)
            }

            ViewThatFits(in: .horizontal) {
                wideContent
                compactContent
            }
        }
        .padding(padding)
        .background(
            RoundedRectangle(cornerRadius: compact ? 18 : 22, style: .continuous)
                .fill(AppTheme.elevatedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: compact ? 18 : 22, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: compact ? 10 : 16, y: compact ? 5 : 7)
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        .listRowBackground(Color.clear)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(accessibilitySummary)
    }

    private var wideContent: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) { dateBadge; eventSummary }
            eventMetaPills
        }
    }

    private var compactContent: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) { dateBadge; eventSummary }
            eventMetaPills
        }
    }

    private var dateBadge: some View {
        VStack(spacing: 2) {
            Text(event.date.formatted(.dateTime.month(.abbreviated)).uppercased())
                .font(.caption.weight(.bold))
                .kerning(1.2)
                .foregroundStyle(AppTheme.brandGold)
            Text(event.date.formatted(.dateTime.day()))
                .font(.system(size: 26, weight: .heavy))
                .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863))
        }
        .frame(width: 56, height: 60)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppTheme.brandRed)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(AppTheme.brandGold.opacity(0.4), lineWidth: 1)
        )
        .accessibilityHidden(true)
    }

    private var eventSummary: some View {
        VStack(alignment: .leading, spacing: 7) {
            HStack(alignment: .top) {
                Text(event.type.rawValue.uppercased())
                    .font(.caption.weight(.bold))
                    .kerning(0.8)
                    .foregroundStyle(AppTheme.brandGold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(
                        Capsule(style: .continuous).fill(AppTheme.brandRed)
                    )
                    .overlay(
                        Capsule(style: .continuous)
                            .stroke(AppTheme.brandGold.opacity(0.4), lineWidth: 1)
                    )
                Spacer(minLength: 8)
                favoriteIndicator
            }

            Text(event.title)
                .font(.title3.weight(.bold))
                .foregroundStyle(AppTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 8) {
                Label(event.dateDisplay(style: .abbreviated), systemImage: "calendar")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.tail)

                Spacer(minLength: 6)

                Text(event.relativeDayDescriptor)
                    .font(.caption2.weight(.bold))
                    .kerning(0.3)
                    .foregroundStyle(event.isUpcoming ? AppTheme.brandRedDark : .secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        Capsule(style: .continuous)
                            .fill(event.isUpcoming ? AppTheme.brandGold.opacity(0.28) : Color.secondary.opacity(0.15))
                    )
                    .lineLimit(1)
                    .fixedSize()
                    .layoutPriority(1)
                    .accessibilityHidden(true)
            }

            if !event.venue.isEmpty {
                Label(event.venue, systemImage: "mappin")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
    }

    @ViewBuilder
    private var favoriteIndicator: some View {
        if isFavorite {
            Image(systemName: "heart.fill")
                .foregroundStyle(AppTheme.brandGold)
                .accessibilityLabel("Saved")
        } else {
            Image(systemName: "arrow.up.forward.circle.fill")
                .foregroundStyle(AppTheme.brandRed.opacity(0.4))
                .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var eventMetaPills: some View {
        if event.hasVendors || !event.weatherSummary.isEmpty {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 7) { pillContent }
                VStack(alignment: .leading, spacing: 7) { pillContent }
            }
        }
    }

    @ViewBuilder private var pillContent: some View {
        if event.hasVendors { Pill(text: "Vendors", systemImage: "storefront") }
        if !event.weatherSummary.isEmpty { Pill(text: event.weatherSummary, systemImage: "cloud.sun") }
    }

    private var accessibilitySummary: String {
        let fav = isFavorite ? ", saved" : ""
        let hours = event.hoursDisplay.map { ", \($0)" } ?? ""
        return "\(event.title), \(event.type.rawValue), \(event.dateDisplay())\(hours), \(event.venue)\(fav)"
    }
}


struct Pill: View {
    let text: String
    let systemImage: String

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.bold))
            .kerning(0.4)
            .foregroundStyle(AppTheme.brandGold)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .fixedSize(horizontal: false, vertical: true)
            .background(Capsule(style: .continuous).fill(AppTheme.brandRed))
            .overlay(
                Capsule(style: .continuous)
                    .stroke(AppTheme.brandGold.opacity(0.35), lineWidth: 1)
            )
    }
}


struct EventLocalArtwork: View {
    let event: Event
    let height: CGFloat
    @Environment(\.colorScheme) private var colorScheme

    private var locationText: String {
        event.city.isEmpty ? "Long Island" : event.city
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack(alignment: .bottomLeading) {

                // Sky
                Rectangle()
                    .fill(Color(red: 0.047, green: 0.122, blue: 0.078))

                // Lighter upper sky band
                Rectangle()
                    .fill(Color(red: 0.082, green: 0.180, blue: 0.118))
                    .frame(height: h * 0.45)
                    .frame(maxHeight: .infinity, alignment: .top)

                // Ground
                Rectangle()
                    .fill(Color(red: 0.027, green: 0.072, blue: 0.039))
                    .frame(height: h * 0.32)
                    .frame(maxHeight: .infinity, alignment: .bottom)

                // Horizon rule
                Rectangle()
                    .fill(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.28))
                    .frame(height: 1.5)
                    .offset(y: -h * 0.32)

                // Moon orb
                Circle()
                    .fill(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.22))
                    .frame(width: h * 0.22, height: h * 0.22)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .padding(.top, h * 0.08)
                    .padding(.trailing, w * 0.12)

                Circle()
                    .fill(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.28))
                    .frame(width: h * 0.14, height: h * 0.14)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .padding(.top, h * 0.115)
                    .padding(.trailing, w * 0.155)

                // Lighthouse
                LighthouseShape(width: w * 0.072, height: h * 0.38)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(.trailing, w * 0.06)
                    .padding(.bottom, h * 0.28)

                // Car silhouette — proper side profile
                ClassicCarSilhouette(width: w * 0.60, height: h * 0.38)
                    .padding(.leading, w * 0.04)
                    .padding(.bottom, h * 0.28)

                // Road surface line
                Rectangle()
                    .fill(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.18))
                    .frame(height: 2)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .padding(.bottom, h * 0.28)

                // Location text overlay
                VStack(alignment: .leading, spacing: 3) {
                    Text(locationText.uppercased())
                        .font(.system(size: min(h * 0.13, 22), weight: .heavy))
                        .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863))
                        .kerning(1.0)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                }
                .padding(.horizontal, 14)
                .padding(.bottom, 12)

                // Type chip top left
                Text(event.type.rawValue.uppercased())
                    .font(.caption.weight(.bold))
                    .kerning(0.8)
                    .foregroundStyle(Color(red: 0.722, green: 0.663, blue: 0.416))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(
                        Capsule(style: .continuous)
                            .fill(Color(red: 0.047, green: 0.122, blue: 0.078).opacity(0.85))
                    )
                    .overlay(
                        Capsule(style: .continuous)
                            .stroke(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.5), lineWidth: 1)
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding(12)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(red: 0.722, green: 0.663, blue: 0.416).opacity(0.35), lineWidth: 1)
        )
        .accessibilityHidden(true)
    }
}

// Classic sedan side-profile silhouette using SwiftUI Path
private struct ClassicCarSilhouette: View {
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        Canvas { ctx, size in
            let w = size.width
            let h = size.height
            let cream  = Color(red: 0.929, green: 0.918, blue: 0.863)
            let green  = Color(red: 0.047, green: 0.122, blue: 0.078)
            let gold   = Color(red: 0.722, green: 0.663, blue: 0.416)
            let dark   = Color(red: 0.020, green: 0.050, blue: 0.028)

            // ── Body lower slab ──────────────────────────────────────────
            // A proper long-bonnet sedan: hood extends far right, boot left
            let bodyY  = h * 0.44
            let bodyH  = h * 0.30
            let bodyX0 = w * 0.02
            let bodyX1 = w * 0.98

            var body = Path()
            body.move(to: CGPoint(x: bodyX0 + 14, y: bodyY))
            body.addLine(to: CGPoint(x: bodyX1 - 10, y: bodyY))
            // Rounded front (right) nose
            body.addCurve(
                to:       CGPoint(x: bodyX1,      y: bodyY + 12),
                control1: CGPoint(x: bodyX1 + 2,  y: bodyY),
                control2: CGPoint(x: bodyX1,      y: bodyY + 4)
            )
            body.addLine(to: CGPoint(x: bodyX1,      y: bodyY + bodyH - 10))
            body.addCurve(
                to:       CGPoint(x: bodyX1 - 10, y: bodyY + bodyH),
                control1: CGPoint(x: bodyX1,      y: bodyY + bodyH),
                control2: CGPoint(x: bodyX1 - 4,  y: bodyY + bodyH)
            )
            body.addLine(to: CGPoint(x: bodyX0 + 14, y: bodyY + bodyH))
            body.addCurve(
                to:       CGPoint(x: bodyX0, y: bodyY + bodyH - 14),
                control1: CGPoint(x: bodyX0 + 4, y: bodyY + bodyH),
                control2: CGPoint(x: bodyX0, y: bodyY + bodyH - 4)
            )
            // Rear boot / trunk kick-up
            body.addLine(to: CGPoint(x: bodyX0, y: bodyY + 14))
            body.addCurve(
                to:       CGPoint(x: bodyX0 + 14, y: bodyY),
                control1: CGPoint(x: bodyX0,      y: bodyY),
                control2: CGPoint(x: bodyX0 + 4,  y: bodyY)
            )
            body.closeSubpath()
            ctx.fill(body, with: .color(cream))

            // ── Greenhouse / cabin ───────────────────────────────────────
            // Sits roughly centre-right of body, classic fastback-ish roofline
            let cabX0  = w * 0.24   // rear pillar base (C-pillar)
            let cabX1  = w * 0.82   // front pillar base (A-pillar)
            let cabTopY = bodyY - h * 0.34
            let cabMidX = w * 0.54  // roof peak x

            var cab = Path()
            cab.move(to: CGPoint(x: cabX0, y: bodyY))
            // C-pillar — slight rake back
            cab.addCurve(
                to:       CGPoint(x: cabX0 + w * 0.04, y: cabTopY + h * 0.08),
                control1: CGPoint(x: cabX0 - w * 0.02, y: bodyY - h * 0.10),
                control2: CGPoint(x: cabX0 + w * 0.01, y: cabTopY + h * 0.14)
            )
            // Rear roof edge → peak
            cab.addCurve(
                to:       CGPoint(x: cabMidX, y: cabTopY),
                control1: CGPoint(x: cabX0 + w * 0.10, y: cabTopY),
                control2: CGPoint(x: cabMidX - w * 0.06, y: cabTopY)
            )
            // Peak → A-pillar top
            cab.addCurve(
                to:       CGPoint(x: cabX1 - w * 0.02, y: cabTopY + h * 0.04),
                control1: CGPoint(x: cabMidX + w * 0.06, y: cabTopY),
                control2: CGPoint(x: cabX1 - w * 0.06, y: cabTopY + h * 0.01)
            )
            // A-pillar — steep rake forward
            cab.addCurve(
                to:       CGPoint(x: cabX1, y: bodyY),
                control1: CGPoint(x: cabX1 + w * 0.02, y: cabTopY + h * 0.14),
                control2: CGPoint(x: cabX1 + w * 0.01, y: bodyY - h * 0.04)
            )
            cab.addLine(to: CGPoint(x: cabX0, y: bodyY))
            cab.closeSubpath()
            ctx.fill(cab, with: .color(cream))

            // ── Window glass ─────────────────────────────────────────────
            let glassInset: CGFloat = 5
            let glassTopY = cabTopY + h * 0.04

            // Rear quarter window (small, behind C-pillar)
            var rearQtr = Path()
            rearQtr.move(to: CGPoint(x: cabX0 + glassInset + 4, y: bodyY - 4))
            rearQtr.addLine(to: CGPoint(x: cabX0 + glassInset + 4 + w * 0.05, y: bodyY - 4))
            rearQtr.addLine(to: CGPoint(x: cabX0 + glassInset + w * 0.06, y: glassTopY + h * 0.10))
            rearQtr.addLine(to: CGPoint(x: cabX0 + glassInset, y: glassTopY + h * 0.10))
            rearQtr.closeSubpath()
            ctx.fill(rearQtr, with: .color(green.opacity(0.6)))

            // Main side glass — single long pane (side windows)
            let glassX0 = cabX0 + glassInset + w * 0.065
            let glassX1 = cabX1 - glassInset - w * 0.04
            let glassBot = bodyY - 4

            var glass = Path()
            glass.move(to: CGPoint(x: glassX0, y: glassBot))
            glass.addLine(to: CGPoint(x: glassX1, y: glassBot))
            // A-pillar slope
            glass.addCurve(
                to:       CGPoint(x: glassX1 - w * 0.015, y: glassTopY + h * 0.06),
                control1: CGPoint(x: glassX1 + w * 0.01,  y: glassBot - h * 0.06),
                control2: CGPoint(x: glassX1 - w * 0.005, y: glassTopY + h * 0.10)
            )
            glass.addLine(to: CGPoint(x: glassX0 + w * 0.01, y: glassTopY + h * 0.04))
            glass.addLine(to: CGPoint(x: glassX0, y: glassBot))
            glass.closeSubpath()
            ctx.fill(glass, with: .color(green.opacity(0.55)))

            // Glass highlight
            var glassHL = Path()
            glassHL.move(to: CGPoint(x: glassX0 + 4, y: glassBot - 6))
            glassHL.addLine(to: CGPoint(x: glassX0 + w * 0.08, y: glassBot - 6))
            glassHL.addLine(to: CGPoint(x: glassX0 + w * 0.07, y: glassTopY + h * 0.10))
            glassHL.addLine(to: CGPoint(x: glassX0 + 4, y: glassTopY + h * 0.10))
            glassHL.closeSubpath()
            ctx.fill(glassHL, with: .color(cream.opacity(0.12)))

            // B-pillar divider
            var bpillar = Path()
            bpillar.move(to: CGPoint(x: w * 0.53, y: glassBot))
            bpillar.addLine(to: CGPoint(x: w * 0.53 + 5, y: glassBot))
            bpillar.addLine(to: CGPoint(x: w * 0.53 + 5, y: glassTopY + h * 0.05))
            bpillar.addLine(to: CGPoint(x: w * 0.53, y: glassTopY + h * 0.05))
            bpillar.closeSubpath()
            ctx.fill(bpillar, with: .color(dark))

            // ── Chrome beltline stripe ───────────────────────────────────
            var belt = Path()
            belt.move(to: CGPoint(x: bodyX0 + 10, y: bodyY + bodyH * 0.36))
            belt.addLine(to: CGPoint(x: bodyX1 - 12, y: bodyY + bodyH * 0.36))
            belt.addLine(to: CGPoint(x: bodyX1 - 12, y: bodyY + bodyH * 0.36 + 5))
            belt.addLine(to: CGPoint(x: bodyX0 + 10, y: bodyY + bodyH * 0.36 + 5))
            belt.closeSubpath()
            ctx.fill(belt, with: .color(gold.opacity(0.85)))

            // ── Headlight (right/front) ──────────────────────────────────
            let hlX = bodyX1 - 16
            let hlY = bodyY + bodyH * 0.32
            var hl = Path()
            hl.addEllipse(in: CGRect(x: hlX - 18, y: hlY - 10, width: 22, height: 16))
            ctx.fill(hl, with: .color(dark))
            var hlInner = Path()
            hlInner.addEllipse(in: CGRect(x: hlX - 14, y: hlY - 7, width: 14, height: 10))
            ctx.fill(hlInner, with: .color(Color(red: 0.5, green: 0.6, blue: 0.55).opacity(0.8)))
            var hlBulb = Path()
            hlBulb.addEllipse(in: CGRect(x: hlX - 9, y: hlY - 4.5, width: 7, height: 6))
            ctx.fill(hlBulb, with: .color(Color(red: 0.9, green: 0.85, blue: 0.6).opacity(0.7)))

            // ── Tail-light cluster (left/rear) ──────────────────────────
            let tlX = bodyX0 + 4
            let tlY = bodyY + bodyH * 0.28
            var tl = Path()
            tl.addRoundedRect(in: CGRect(x: tlX, y: tlY, width: 10, height: bodyH * 0.40), cornerSize: CGSize(width: 3, height: 3))
            ctx.fill(tl, with: .color(Color(red: 0.6, green: 0.12, blue: 0.08).opacity(0.85)))
            var tlInner = Path()
            tlInner.addRoundedRect(in: CGRect(x: tlX + 2, y: tlY + 2, width: 6, height: bodyH * 0.40 - 4), cornerSize: CGSize(width: 2, height: 2))
            ctx.fill(tlInner, with: .color(Color(red: 0.75, green: 0.18, blue: 0.10).opacity(0.7)))

            // ── Wheels ───────────────────────────────────────────────────
            let wheelY   = bodyY + bodyH - 2
            let wheelR: CGFloat = h * 0.245
            let wheelXR  = w * 0.76   // front (right)
            let wheelXL  = w * 0.26   // rear  (left)

            for wx in [wheelXL, wheelXR] {
                // Tyre
                var tyre = Path()
                tyre.addEllipse(in: CGRect(x: wx - wheelR, y: wheelY - wheelR, width: wheelR * 2, height: wheelR * 2))
                ctx.fill(tyre, with: .color(Color(red: 0.10, green: 0.10, blue: 0.09)))

                // Rim ring
                var rim = Path()
                rim.addEllipse(in: CGRect(x: wx - wheelR * 0.74, y: wheelY - wheelR * 0.74, width: wheelR * 1.48, height: wheelR * 1.48))
                ctx.fill(rim, with: .color(Color(red: 0.42, green: 0.38, blue: 0.28)))
                ctx.stroke(Path(ellipseIn: CGRect(x: wx - wheelR * 0.74, y: wheelY - wheelR * 0.74, width: wheelR * 1.48, height: wheelR * 1.48)),
                           with: .color(Color(red: 0.55, green: 0.50, blue: 0.36)), lineWidth: 2)

                // 5 spokes
                let spokeR = wheelR * 0.70
                for i in 0..<5 {
                    let angle = Double(i) * .pi * 2.0 / 5.0 - .pi / 2.0
                    let ex = wx + CGFloat(cos(angle)) * spokeR
                    let ey = wheelY + CGFloat(sin(angle)) * spokeR
                    var spoke = Path()
                    spoke.move(to: CGPoint(x: wx, y: wheelY))
                    spoke.addLine(to: CGPoint(x: ex, y: ey))
                    ctx.stroke(spoke, with: .color(Color(red: 0.55, green: 0.50, blue: 0.36)), style: StrokeStyle(lineWidth: 5, lineCap: .round))
                }

                // Hub cap
                var hub = Path()
                hub.addEllipse(in: CGRect(x: wx - wheelR * 0.20, y: wheelY - wheelR * 0.20, width: wheelR * 0.40, height: wheelR * 0.40))
                ctx.fill(hub, with: .color(gold))
            }

            // Wheel arch shadow on body
            for wx in [wheelXL, wheelXR] {
                var shadow = Path()
                shadow.addEllipse(in: CGRect(x: wx - wheelR * 0.88, y: wheelY - wheelR * 0.28, width: wheelR * 1.76, height: wheelR * 0.28))
                ctx.fill(shadow, with: .color(dark.opacity(0.5)))
            }

            // ── Door seam ───────────────────────────────────────────────
            var seam = Path()
            seam.move(to: CGPoint(x: w * 0.51, y: bodyY + 2))
            seam.addLine(to: CGPoint(x: w * 0.51, y: bodyY + bodyH - 2))
            ctx.stroke(seam, with: .color(dark.opacity(0.35)), lineWidth: 1.5)

            // ── Door handle ─────────────────────────────────────────────
            var handle = Path()
            handle.addRoundedRect(in: CGRect(x: w * 0.43, y: bodyY + bodyH * 0.42, width: w * 0.07, height: h * 0.04), cornerSize: CGSize(width: 3, height: 3))
            ctx.fill(handle, with: .color(Color(red: 0.60, green: 0.55, blue: 0.44)))
        }
        .frame(width: width, height: height)
    }
}

private struct LighthouseShape: View {
    let width: CGFloat
    let height: CGFloat

    var body: some View {
        Canvas { ctx, size in
            let w = size.width
            let h = size.height
            let cream = Color(red: 0.929, green: 0.918, blue: 0.863).opacity(0.90)
            let dark  = Color(red: 0.047, green: 0.122, blue: 0.078)
            let gold  = Color(red: 0.722, green: 0.663, blue: 0.416)

            // Tower body — tapered trapezoid
            var tower = Path()
            tower.move(to:    CGPoint(x: w * 0.18, y: h))
            tower.addLine(to: CGPoint(x: w * 0.82, y: h))
            tower.addLine(to: CGPoint(x: w * 0.72, y: h * 0.28))
            tower.addLine(to: CGPoint(x: w * 0.28, y: h * 0.28))
            tower.closeSubpath()
            ctx.fill(tower, with: .color(cream))

            // Shadow side on tower
            var towerShadow = Path()
            towerShadow.move(to:    CGPoint(x: w * 0.18, y: h))
            towerShadow.addLine(to: CGPoint(x: w * 0.42, y: h))
            towerShadow.addLine(to: CGPoint(x: w * 0.34, y: h * 0.28))
            towerShadow.addLine(to: CGPoint(x: w * 0.28, y: h * 0.28))
            towerShadow.closeSubpath()
            ctx.fill(towerShadow, with: .color(dark.opacity(0.28)))

            // Red band
            var band = Path()
            band.addRect(CGRect(x: w * 0.20, y: h * 0.60, width: w * 0.60, height: h * 0.12))
            ctx.fill(band, with: .color(Color(red: 0.55, green: 0.12, blue: 0.08)))

            // Lantern room
            var lantern = Path()
            lantern.addRoundedRect(in: CGRect(x: w * 0.22, y: h * 0.16, width: w * 0.56, height: h * 0.14), cornerSize: CGSize(width: 3, height: 3))
            ctx.fill(lantern, with: .color(Color(red: 0.28, green: 0.44, blue: 0.50).opacity(0.85)))

            // Lantern glow
            var glow = Path()
            glow.addEllipse(in: CGRect(x: w * 0.30, y: h * 0.18, width: w * 0.40, height: h * 0.10))
            ctx.fill(glow, with: .color(gold.opacity(0.55)))

            // Cap / roof
            var cap = Path()
            cap.move(to:    CGPoint(x: w * 0.18, y: h * 0.16))
            cap.addLine(to: CGPoint(x: w * 0.82, y: h * 0.16))
            cap.addLine(to: CGPoint(x: w * 0.50, y: 0))
            cap.closeSubpath()
            ctx.fill(cap, with: .color(dark))
        }
        .frame(width: width, height: height)
    }
}


struct EventPhotoThumbnail: View {
    let photoURL: String

    var body: some View {
        let screenWidth = ScreenMetrics.width
        let imageHeight = LayoutGuide.imageHeight(for: screenWidth)

        EventRemoteImage(
            photoURL: photoURL,
            targetSize: CGSize(
                width: max(screenWidth - 48, 240),
                height: imageHeight
            )
        ) {
            ZStack {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(AppTheme.brandRedSoft)

                Image(systemName: "photo")
                    .font(.title2)
                    .foregroundStyle(AppTheme.accentInk)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: imageHeight)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
    }
}

struct EventPhotoGallery: View {
    let photoURLs: [String]
    @State private var selection = 0

    var body: some View {
        GeometryReader { proxy in
            TabView(selection: $selection) {
                ForEach(Array(photoURLs.enumerated()), id: \.offset) { index, photoURL in
                    Group {
                        if abs(index - selection) <= 1 {
                            EventRemoteImage(
                                photoURL: photoURL,
                                targetSize: CGSize(width: proxy.size.width, height: proxy.size.height)
                            ) {
                                galleryPlaceholder
                            }
                        } else {
                            galleryPlaceholder
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(AppTheme.brandRedBorder, lineWidth: 1)
                    )
                    .padding(.vertical, 2)
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: photoURLs.count > 1 ? .automatic : .never))
        }
        .frame(height: LayoutGuide.galleryHeight(for: ScreenMetrics.width))
    }

    private var galleryPlaceholder: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(AppTheme.brandRedSoft)

            VStack(spacing: 10) {
                Image(systemName: "photo.on.rectangle")
                    .font(.title2)
                Text("Event photo unavailable")
                    .font(.footnote.weight(.semibold))
            }
            .foregroundStyle(AppTheme.accentInk)
        }
    }
}

/// The bundled artwork banner shown when an event has no photo of its own.
///
/// Sizing is driven by the container rather than the image. `Image.resizable()
/// .aspectRatio(contentMode: .fill)` reports `height × imageAspectRatio` as its own
/// width — 436pt for the 800×440 artwork at a 240pt height — and `.clipped()` only
/// clips the drawing, not the frame. That leaked width became the minimum width of
/// the whole scrolling stack and pushed every card off the right edge of the screen.
/// Laying the image into a `Color.clear` overlay keeps the intrinsic width contained.
struct EventPlaceholderBanner: View {
    let height: CGFloat
    var cornerRadius: CGFloat = 0

    var body: some View {
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .overlay(
                Image("EventPlaceholder")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .accessibilityHidden(true)
    }
}

struct EventRemoteImage<Placeholder: View>: View {
    let photoURL: String
    let targetSize: CGSize
    @ViewBuilder let placeholder: Placeholder
    @StateObject private var loader = EventImageLoader()
    @Environment(\.displayScale) private var displayScale

    var body: some View {
        ZStack {
            placeholder

            switch loader.phase {
            case .idle, .loading:
                ProgressView()
            case .success(let image):
                // Same containment as EventPlaceholderBanner — a remote photo's
                // aspect ratio is arbitrary, so it must never drive the layout width.
                Color.clear
                    .overlay(image.resizable().aspectRatio(contentMode: .fill))
            case .failure:
                EmptyView()
            }
        }
        .clipped()
        .task(id: photoURL) {
            await loader.load(photoURL: photoURL, targetSize: targetSize, scale: displayScale)
        }
        .onDisappear {
            loader.cancel()
        }
    }
}

@MainActor
final class EventImageLoader: ObservableObject {
    enum Phase {
        case idle
        case loading
        case success(Image)
        case failure
    }

    private static let cache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 16
        cache.totalCostLimit = 24 * 1024 * 1024
        return cache
    }()
    private static let maxDownloadBytes = 12 * 1024 * 1024
    private static let maxPixelDimension: CGFloat = 1_600

    @Published private(set) var phase: Phase = .idle
    private var loadTask: Task<Void, Never>?
    private var currentPhotoURL: String?

    func load(photoURL: String, targetSize: CGSize, scale: CGFloat) async {
        let normalizedPhotoURL = photoURL.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !normalizedPhotoURL.isEmpty else {
            phase = .failure
            return
        }

        if currentPhotoURL != normalizedPhotoURL {
            loadTask?.cancel()
            loadTask = nil
            currentPhotoURL = normalizedPhotoURL
            phase = .idle
        } else if case .success = phase {
            return
        } else if case .loading = phase {
            return
        }

        guard let url = URL(string: normalizedPhotoURL),
              let scheme = url.scheme?.lowercased(),
              ["http", "https"].contains(scheme) else {
            phase = .failure
            return
        }

        if let cachedImage = Self.cache.object(forKey: normalizedPhotoURL as NSString) {
            phase = .success(Image(uiImage: cachedImage))
            return
        }

        phase = .loading
        loadTask?.cancel()

        loadTask = Task(priority: .utility) {
            do {
                var request = URLRequest(url: url)
                request.cachePolicy = .returnCacheDataElseLoad
                request.timeoutInterval = 20
                let (data, response) = try await URLSession.shared.data(for: request)
                try Task.checkCancellation()

                guard let httpResponse = response as? HTTPURLResponse,
                      (200...299).contains(httpResponse.statusCode) else {
                    await MainActor.run {
                        self.phase = .failure
                    }
                    return
                }

                if let mimeType = httpResponse.mimeType,
                   !mimeType.lowercased().hasPrefix("image/") {
                    await MainActor.run {
                        self.phase = .failure
                    }
                    return
                }

                let expectedLength = httpResponse.expectedContentLength
                if expectedLength > Int64(Self.maxDownloadBytes) {
                    await MainActor.run {
                        self.phase = .failure
                    }
                    return
                }

                if data.count > Self.maxDownloadBytes {
                    await MainActor.run {
                        self.phase = .failure
                    }
                    return
                }

                let boundedTargetSize = CGSize(
                    width: min(max(targetSize.width, 240), Self.maxPixelDimension),
                    height: min(max(targetSize.height, 180), Self.maxPixelDimension)
                )

                guard let image = Self.downsampledImage(data: data, targetSize: boundedTargetSize, scale: scale) else {
                    await MainActor.run {
                        self.phase = .failure
                    }
                    return
                }

                let cost = Int(image.size.width * image.size.height * image.scale * image.scale * 4)
                Self.cache.setObject(image, forKey: normalizedPhotoURL as NSString, cost: cost)

                await MainActor.run {
                    self.phase = .success(Image(uiImage: image))
                }
            } catch {
                if Task.isCancelled { return }
                await MainActor.run {
                    self.phase = .failure
                }
            }
        }

        await loadTask?.value
    }

    func cancel() {
        loadTask?.cancel()
        loadTask = nil
        if case .loading = phase {
            phase = .idle
        }
    }

    private static func downsampledImage(data: Data, targetSize: CGSize, scale: CGFloat) -> UIImage? {
        let maxDimension = max(targetSize.width, targetSize.height) * max(scale, 1)
        let options: CFDictionary = [
            kCGImageSourceShouldCache: false
        ] as CFDictionary

        guard let source = CGImageSourceCreateWithData(data as CFData, options) else {
            return nil
        }

        let downsampleOptions: CFDictionary = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: max(256, Int(maxDimension.rounded(.up)))
        ] as CFDictionary

        guard let cgImage = CGImageSourceCreateThumbnailAtIndex(source, 0, downsampleOptions) else {
            return nil
        }

        return UIImage(cgImage: cgImage)
    }
}

/// The contents of one Quick Actions tile. Shared with `ShareLink`, which has to own
/// its own button and so can't simply be an `ActionTile`.
struct ActionTileLabel: View {
    let title: String
    let systemImage: String
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: systemImage)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(AppTheme.brandGold)
            Text(title)
                .font(.subheadline.weight(.bold))
                .lineLimit(2)
                .minimumScaleFactor(0.85)
                .multilineTextAlignment(.center)
                .foregroundStyle(AppTheme.ink)
        }
        .frame(maxWidth: .infinity, minHeight: dynamicTypeSize.isAccessibilitySize ? 72 : 64)
    }
}

private struct ActionTileSurface: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(AppTheme.actionSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(AppTheme.brandRedBorder, lineWidth: 1)
            )
            .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 8, y: 4)
    }
}

extension View {
    func actionTileSurface() -> some View {
        modifier(ActionTileSurface())
    }
}

struct ActionTile: View {
    let title: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ActionTileLabel(title: title, systemImage: systemImage)
        }
        .buttonStyle(.plain)
        .actionTileSurface()
        .accessibilityHint("Opens \(title)")
    }
}


struct DetailInfoCard<Content: View>: View {
    let title: String
    let systemImage: String
    @ViewBuilder let content: Content
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: systemImage)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(AppTheme.brandGold)
                    .frame(width: 28, height: 28)
                    .background(
                        RoundedRectangle(cornerRadius: 7, style: .continuous)
                            .fill(AppTheme.brandRed)
                    )
                Text(title.uppercased())
                    .font(.subheadline.weight(.heavy))
                    .kerning(0.8)
                    .foregroundStyle(AppTheme.ink)
            }
            content
        }
        .padding(dynamicTypeSize.isAccessibilitySize ? 14 : 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.elevatedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 14, y: 7)
    }
}


struct MetricTile: View {
    let title: String
    let value: String
    let subtitle: String
    let systemImage: String
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 5) {
                Image(systemName: systemImage)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(AppTheme.brandGold)
                Text(title.uppercased())
                    .font(.caption.weight(.bold))
                    .kerning(0.6)
                    .foregroundStyle(AppTheme.brandGold)
            }

            Text(value)
                .font(.title3.weight(.heavy))
                .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863))
                .lineLimit(2)
                .minimumScaleFactor(0.7)

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(Color(red: 0.929, green: 0.918, blue: 0.863).opacity(0.55))
        }
        .frame(maxWidth: .infinity, minHeight: dynamicTypeSize.isAccessibilitySize ? 84 : 88, alignment: .leading)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(AppTheme.brandRed)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(AppTheme.brandGold.opacity(0.35), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 10, y: 5)
    }
}


private enum LongIslandCarClubCouncilEvents {
    static let events: [Event] = [
        raw(month: 4, day: 11, type: .cruiseNight, "Poker Run/Car Cruise by Empire Galaxies", "Old Bethpage to North Fork", "Old Bethpage", contactPhone: "5168609309", notes: "Open to all automotive enthusiasts. Optional lunch at end of run. www.EmpireGalaxies.org"),
        raw(month: 4, day: 11, type: .carShow, "Cadillac LaSalle Car Show", "Vanderbilt Museum & Planetarium", "Centerport", rainMonth: 4, rainDay: 12, contactPhone: "9176996693", entryFee: "$20 admission", hasVendors: true, notes: "Open to all cars. Trophies, food truck, vendors."),
        raw(month: 4, day: 19, type: .carShow, "Yaphank Garage Open House", "Yaphank Garage", "Yaphank", hour: 10, minute: 0, contactPhone: "6315536975", notes: "10am-2pm. SCPD vehicle display and more."),
        raw(month: 4, day: 23, type: .carShow, "Spring Carlisle Swap Meet", "Carlisle Fairgrounds", "Carlisle", state: "PA", notes: "April 23-25. www.CarsatCarlisle.com"),
        raw(month: 4, day: 26, type: .carShow, "Car Show & Swap Meet by GNYR AACA", "American Legion #144", "Williston Park", address: "730 Willis Ave", rainMonth: 5, rainDay: 2, contactPhone: "6318757733", entryFee: "$10 admission", notes: "R22REO@aol.com"),
        raw(month: 4, day: 26, type: .carShow, "TOBAY Beach Car Show", "TOBAY Beach", "Massapequa", rainMonth: 5, rainDay: 2, contactPhone: "5167974121", notes: "Go to www.CARSHOWLI.com for details."),
        raw(month: 5, day: 2, type: .carShow, "Hofstra Motorsports Engineering Club Spring Car Show", "Hofstra University East Gate parking lot", "Hempstead", contactPhone: "5162341304", showCarFee: "$15", notes: "Open to all cars and trucks. Trophies for multiple categories."),
        raw(month: 5, day: 16, type: .carShow, "Car Show for Family Values by American Muscle", "Buffalo Wild Wings", "Farmingdale", contactPhone: "6316083778"),
        raw(month: 5, day: 16, type: .carShow, "East Williston Fire Department Car Show", "East Williston Fire Department", "East Williston", hour: 11, minute: 0, contactPhone: "5162685500", notes: "11am-3pm. Judged or display."),
        raw(month: 5, day: 17, type: .carShow, "Dust Off Show & Swap Meet by LI/NYC Olds Club", "Merrick", "Merrick", rainMonth: 5, rainDay: 31, contactPhone: "5166416464", hasVendors: true, notes: "49th annual show open to all. Music, food, awards and vendors."),
        raw(month: 5, day: 17, type: .carShow, "Long Island Charity Car Show", "Smith Haven Mall", "Lake Grove", hour: 9, minute: 0, rainMonth: 5, rainDay: 31, contactPhone: "6315536975", notes: "9am-2pm."),
        raw(month: 5, day: 17, type: .carShow, "Vintage Wings & Wheels Cars & Planes", "Bayport Aerodrome", "Bayport", contactPhone: "5163814408"),
        raw(month: 5, day: 24, type: .carShow, "Buick & Opel Car Show by LI Buick Club", "Wantagh Train Station", "Wantagh", rainMonth: 5, rainDay: 31, contactPhone: "5166064620", notes: "46th annual Buick Club show. Proceeds go to Tunnel to Towers and Island Harvest."),
        raw(month: 5, day: 30, type: .carShow, "Car Show by East End Olds Club and K of C #7278", "St. Frances RC Church", "Coram", rainMonth: 6, rainDay: 27, contactPhone: "6316809399", notes: "Five classes of trophies. Proceeds go to end hunger in the local community."),
        raw(month: 5, day: 31, type: .carShow, "Car Show at Buffalo Wild Wings by American Muscle Car Club", "Buffalo Wild Wings", "Farmingdale", rainMonth: 6, rainDay: 7, contactPhone: "9177963320", notes: "Judging, trophies, raffles, 50/50, food discounts and door prizes. vincg@aol.com"),
        raw(month: 6, day: 7, type: .carShow, "60th Annual Car Show by GNYR Greater NY", "Old Westbury Gardens", "Westbury", rainMonth: 6, rainDay: 14, contactPhone: "6318757733", notes: "Judging and awards. Over 20 classes with 1st, 2nd and 3rd place awards. Kid friendly."),
        raw(month: 6, day: 7, type: .carShow, "Corvette & GM 1912 to 2026 Car Show by LI Corvette Owners Association", "Atlantic Chevrolet", "Bay Shore", rainMonth: 7, rainDay: 12, contactPhone: "5166393666", notes: "Trophies, food, judged and non-judged participation."),
        raw(month: 6, day: 13, type: .carShow, "Collector Car Show at NYS Veterans Home", "New York State Veterans Home", "Stony Brook", address: "100 Patriots Road", hour: 9, minute: 30, contactPhone: "6314955546", entryFee: "No entry fee", notes: "9:30am-12:30pm. Located on the east campus of Stony Brook University near the hospital. Hosted by the Veterans Home and the Vanderbilt Cup Region of the Antique Automobile Club of America. Open to all collector car clubs. No judging, no trophies, no outside vendors. Free coffee and donuts plus entertainment. Food available for purchase in the cafeteria. Rescheduled from May 9, 2026. Call or text Sal Grenci with questions."),
        raw(month: 6, day: 14, type: .carShow, "Blue Angel Car Show for Suicide Prevention", "Nassau Community College", "Garden City", rainMonth: 6, rainDay: 21, contactPhone: "5163533116", hasVendors: true, notes: "Food trucks, live music, raffles and vendors. Additional contact: 631-678-5709."),
        raw(month: 6, day: 14, type: .carShow, "Law Enforcement Fundraiser Car Show", "St. Anthony's High School", "South Huntington", rainMonth: 6, rainDay: 28, contactPhone: "6319013608", notes: "Open to all cars and trucks. Awards, food and music. Benefitting Officers Michael Hyland and Patricia Espinosa. Hosted by the Centurion Cruisers Car Club."),
        raw(month: 6, day: 14, type: .carShow, "Mustang/Shelby Club of LI Mustang & Ford Car Show", "Ford of Port Jefferson", "Port Jefferson", rainMonth: 7, rainDay: 19, contactPhone: "6312757786", notes: "Judged show open to all Ford cars and trucks. VP2@mscli.com"),
        raw(month: 6, day: 28, type: .carShow, "Morgan Park Waterfront Car Show by Gold Coast Cruisers", "Morgan Park", "Glen Cove", rainMonth: 9, rainDay: 13, contactPhone: "5165810129", hasVendors: true, notes: "Open to all cars. Benefitting St. Jude's. Live music, food trucks and trophies."),
        raw(month: 6, day: 28, type: .carShow, "Bellport Fire Department Car Show", "Bellport Fire Department", "Bellport", rainMonth: 7, rainDay: 6, contactPhone: "9176974634", hasVendors: true, notes: "Music, raffles and vendors."),
        raw(month: 7, day: 10, type: .cruiseNight, "National Collector Car Appreciation Day Cruise to the Beach", "TOBAY Beach", "Massapequa", contactPhone: "5168609309", notes: "Classic cars meet at TOBAY Beach from western Nassau, central Nassau and western Suffolk staging points. Organized by LI Car Club Council and Town of Oyster Bay Special Events. No fee."),
        raw(month: 7, day: 12, type: .carShow, "Charity Car Show by LI Vettes for Last Hope Animal Shelter", "Bethpage", "Bethpage", rainMonth: 7, rainDay: 19, contactPhone: "5162360850", hasVendors: true, notes: "Open to all cars and trucks. Food, vendors and judging. Pre-registration recommended."),
        raw(month: 7, day: 15, type: .cruiseNight, "Cars and Kids Family Cruise Night", "St. Elizabeth's Church", "Melville", rainMonth: 7, rainDay: 16, contactPhone: "5166509095", notes: "Music, raffles, food and awards benefitting St. Elizabeth's R.C. Church by Centurion Cruisers Car Club."),
        raw(month: 7, day: 25, type: .carShow, "Car Show by Loose Nuts Car Club", "Good Shepherd Church", "Levittown", contactPhone: "5164177626", notes: "Benefitting Good Shepherd Church."),
        raw(month: 7, day: 25, type: .carShow, "Car Show by Eastern LI Cruisers", "Stony Brook Christian Assembly", "East Setauket", contactPhone: "6317669212", notes: "Benefitting Stony Brook Christian Assembly."),
        raw(month: 8, day: 1, type: .carShow, "Car Show benefitting Guide Dog Foundation by Centurion Cruiser Car Club", "Comsewogue High School", "Port Jefferson Station", contactPhone: "5515794122", hasVendors: true, notes: "Music, food, vendors and guide dogs."),
        raw(month: 8, day: 8, type: .carShow, "Museum of American Armor Car Show by Empire Galaxie & Back in Time Clubs", "Museum of American Armor", "Old Bethpage", rainMonth: 8, rainDay: 9, contactPhone: "5168609309", notes: "Open to all. Cars, music, food, trophies and American military history."),
        raw(month: 8, day: 16, type: .carShow, "Big Rig & Antique Truck Show by ATHS", "37-18 Sound Ave", "Riverhead", contactPhone: "6462085442", entryFee: "Free admission", notes: "Featuring military vehicles and classic cars. Food and participation awards."),
        raw(month: 8, day: 16, type: .carShow, "Car Show with judging by East End Olds Club", "The Maples", "Manorville", rainMonth: 8, rainDay: 23, contactPhone: "6316809399", notes: "Benefitting LI Harry Chapin Food Bank and William Floyd BOCES Scholarship fund."),
        raw(month: 8, day: 23, type: .carShow, "Free Car Show by Back In Time Cruisers", "Total Orthopedics", "Syosset", rainMonth: 8, rainDay: 30, contactPhone: "5165032309"),
        raw(month: 8, day: 23, type: .carShow, "Pontiac Only Car Show by Pontiac & GTO Club", "Coliseum Kitchen", "Plainview", rainMonth: 8, rainDay: 30, contactPhone: "9172087864", notes: "Food, raffles and family fun. Benefitting St. Mary's Hospital of Bayside and St. Jude's Hospital."),
        raw(month: 9, day: 9, type: .carShow, "Car Show for Veterans by VCCA", "St. Albans Veterans Home", "St. Albans", rainMonth: 9, rainDay: 11, contactPhone: "9178375383"),
        raw(month: 9, day: 12, type: .carShow, "Cadillac LaSalle Show", "LIE 495 Welcome Center", "Dix Hills", rainMonth: 9, rainDay: 19, contactPhone: "9176446693", notes: "Open to all."),
        raw(month: 9, day: 12, type: .carShow, "Cars Against Cancer Car Show by LI Metro Packards", "Tanner Park", "Copiague", rainMonth: 9, rainDay: 19, contactPhone: "6319260138", notes: "For antique, classic, custom, muscle and special interest vehicles."),
        raw(month: 9, day: 13, type: .carShow, "Volkswagen Car Show by LIVWC", "Riverhead Bay Motors", "Riverhead", rainMonth: 9, rainDay: 20, contactPhone: "5167618950", hasVendors: true, notes: "23rd annual show. Open to all Volkswagens. Vendors, food, music and family fun."),
        raw(month: 9, day: 13, type: .carShow, "Car Show Fundraiser by Dix Hills Fire Department & LICCC Clubs", "Dix Hills Fire Department", "Dix Hills", contactPhone: "5165219145", notes: "Car show judging by Centurion Car Cruisers Club."),
        raw(month: 9, day: 20, type: .cruiseNight, "Sock Hop Dance by Back In Time Cruisers", "Lindenhurst", "Lindenhurst", contactPhone: "5165032309", notes: "Music and food."),
        raw(month: 9, day: 20, type: .carShow, "Orphan Car Show by Studebaker Car Club", "Centerport Beach", "Centerport", rainMonth: 9, rainDay: 27, contactPhone: "5166982759"),
        raw(month: 9, day: 20, type: .carShow, "Car Show Benefitting Children's Diseases", "Fireman's Training Field", "Merrick", contactPhone: "5166509095", notes: "Hosted by LI Corvette Owners and Centurion Cruisers Car Clubs. Open to all."),
        raw(month: 9, day: 20, type: .cruiseNight, "Car Gathering and Wing Night", "Miller's Ale House", "Commack", hour: 12, rainMonth: 9, rainDay: 27, contactPhone: "6313574313", notes: "Noon to 4pm. roadkingslongisland@gmail.com"),
        raw(month: 9, day: 27, type: .carShow, "Autism Fundraiser Car Show by Centurion Cruisers", "Commack", "Commack", contactPhone: "5166509095", hasVendors: true, notes: "Awards, music and food vendors. Open to cars, trucks and motorcycles. cccarclub@aol.com"),
        raw(month: 9, day: 27, type: .carShow, "TOBAY Beach Car Show", "TOBAY Beach", "Massapequa", rainMonth: 10, rainDay: 4, contactPhone: "5167974121", notes: "Go to www.CARSHOWLI.com for details."),
        raw(month: 10, day: 1, type: .carShow, "Fall Carlisle Swap Meet", "Carlisle Fairgrounds", "Carlisle", state: "PA", notes: "October 1-3. www.CarsatCarlisle.com"),
        raw(month: 10, day: 4, type: .carShow, "Thunderbirds of NY Car Show for all Fords", "Kings Park", "Kings Park", rainMonth: 10, rainDay: 10, contactPhone: "5165260925", notes: "Food, music, trophies and raffles. Benefitting Homes for Heroes."),
        raw(month: 10, day: 7, type: .carShow, "Hershey Fall AACA Swap Meet and Car Show", "Hershey", "Hershey", state: "PA", notes: "October 7-9."),
        raw(month: 10, day: 11, type: .carShow, "All Ford Car Show by MSCLI", "Sayville Ford", "Sayville", rainMonth: 10, rainDay: 18, contactPhone: "6312757786"),
        raw(month: 10, day: 11, type: .carShow, "Vintage Wings & Wheels Car and Plane Show", "Bayport Aerodrome", "Bayport", contactPhone: "5163814408"),
        raw(month: 10, day: 25, type: .carShow, "AACA GNYR Car Show & Swap", "Williston Park", "Williston Park", rainMonth: 11, rainDay: 1, contactPhone: "6318757733", notes: "Open to all vehicles over 25 years old."),
        raw(month: 11, day: 7, type: .carShow, "Classic Car Show & Flea Market by Bronx Mopars/Throggs Neck", "Pelham", "Pelham", rainMonth: 11, rainDay: 14, contactPhone: "9176822262", notes: "Raffles, food trucks and awards. Benefitting Episcopal Church in Pelham."),
        raw(month: 11, day: 8, type: .carShow, "Car Show Benefitting Operation Enduring Care", "Walt Whitman High School", "Huntington Station", contactPhone: "5166509095", notes: "Hosted by Centurion Cruisers Car Club and American Legion Post 1244. cccarclub@aol.com"),
        raw(month: 11, day: 15, type: .carShow, "Thunderbird Only Show", "Vanderbilt Museum", "Centerport", address: "180 Little Neck Rd", contactPhone: "5164452630", notes: "Pre-registration only. Contact BigBird1900@aol.com."),
        raw(month: 11, day: 21, type: .cruiseNight, "Poker Run/Car Cruise by Empire Galaxies", "Old Bethpage to North Fork", "Old Bethpage", contactPhone: "5168609309", notes: "Open to all automotive enthusiasts. Optional lunch at end of run. www.EmpireGalaxies.org")
    ]

    private static let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = Locale(identifier: "en_US_POSIX")
        calendar.timeZone = TimeZone(identifier: "America/New_York") ?? .current
        return calendar
    }()

    private static func raw(
        month: Int,
        day: Int,
        type: EventType,
        _ title: String,
        _ venue: String,
        _ city: String,
        state: String = "NY",
        address: String = "",
        hour: Int? = nil,
        minute: Int = 0,
        rainMonth: Int? = nil,
        rainDay: Int? = nil,
        contactPhone: String = "",
        entryFee: String = "",
        showCarFee: String = "",
        hasVendors: Bool = false,
        notes: String = ""
    ) -> Event {
        let date = makeDate(month: month, day: day, hour: hour, minute: minute)
        let rainDate = rainMonth.flatMap { rainMonth in
            rainDay.map { makeDate(month: rainMonth, day: $0, hour: hour, minute: minute) }
        }
        let detailNotes = [
            notes,
            "Source: 2026 LI Car Club Council Calendar of Events. Events are subject to change; call the contact number for details."
        ]
            .filter { !$0.isEmpty }
            .joined(separator: "\n")

        return Event(
            id: stableUUID(for: "liccc|\(date.timeIntervalSince1970)|\(title)|\(venue)|\(city)"),
            type: type,
            title: title,
            date: date,
            rainDate: rainDate,
            venue: venue,
            address: address,
            city: city,
            state: state,
            zip: "",
            contactName: "Long Island Car Club Council",
            contactEmail: "",
            contactPhone: contactPhone,
            websiteURL: AppLinks.longIslandCarClubCouncilCalendar.absoluteString,
            entryFee: entryFee,
            showCarFee: showCarFee,
            hasVendors: hasVendors || textMentionsVendors(detailNotes),
            notes: detailNotes,
            weatherSummary: "",
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: nil
        )
    }

    private static func makeDate(month: Int, day: Int, hour: Int?, minute: Int) -> Date {
        calendar.date(from: DateComponents(year: 2026, month: month, day: day, hour: hour ?? 0, minute: minute)) ?? .now
    }

    private static func stableUUID(for string: String) -> UUID {
        var upper: UInt64 = 0xcbf29ce484222325
        var lower: UInt64 = 0x84222325cbf29ce4

        for byte in string.utf8 {
            upper ^= UInt64(byte)
            upper &*= 0x100000001b3
            lower ^= UInt64(byte) << 1
            lower &*= 0x100000001b3
        }

        let hex = String(format: "%016llx%016llx", upper, lower)
        let uuidString = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: uuidString) ?? UUID()
    }
}

@MainActor
private enum VanderbiltCupRacesEvents {
    static var events: [Event] {
        listings.map(makeEvent)
    }

    private static let listings: [Listing] = [
        Listing(3, .carShow, "The Famous Captree cars & Coffee Car Show", "Babylon", "NY"),
        Listing(3, .carShow, "The Saint Mary's Kids Classic Car Show", "Maspeth", "NY"),
        Listing(3, .cruiseNight, "Cars & Coffee Meet-up for Drive for Dana", "Lake Grove", "NY"),
        Listing(3, .carShow, "LISRA Long Island's Oldest Car Show & Swap Meet", "Brentwood", "NY"),
        Listing(3, .carShow, "Centerport Fire Department Eagle Truck Co. 30th Annual Car, Truck & Bike Show", "Centerport", "NY"),
        Listing(3, .cruiseNight, "The Cars & Coffee", "Westhampton Beach", "NY"),
        Listing(3, .carShow, "Dodge Charger Exhibition 1966-1974 Model Years", "Brentwood", "NY"),
        Listing(3, .cruiseNight, "The Manhasset Cars & Coffee Morning Meet", "Manhasset", "NY"),
        Listing(3, .carShow, "The Iona Prep Fathers Council Annual Car Show", "New Rochelle", "NY"),
        Listing(3, .carShow, "NAM Knights MC Chapter Car & Bike Show", "Carlstadt", "NJ"),
        Listing(3, .carShow, "Town of Hempstead Spring Dust-Off 2026", "Point Lookout", "NY"),
        Listing(3, .cruiseNight, "The Cars & Coffee Sunday Meet Up", "Setauket", "NY"),
        Listing(4, .cruiseNight, "Stangs of LI Mustang Monday Car Meet-Up", "Farmingville", "NY"),
        Listing(4, .cruiseNight, "The Northport Cruise Night & Car Meet", "Northport", "NY"),
        Listing(4, .cruiseNight, "The Huntington's Car Meet-Up. Huntington Station, NY", "Long Island", "NY"),
        Listing(4, .cruiseNight, "The Monday Night Car Meet-Up at the Lake View Grill", "Calverton", "NY"),
        Listing(5, .carShow, "The LI Needs a Dragstrip Tuesday Night Car Show", "Patchogue", "NY"),
        Listing(5, .cruiseNight, "Tuesday Night Car Meet-Up", "Eastport", "NY"),
        Listing(6, .carShow, "The Nunzi's by the Water Car Show", "Freeport", "NY"),
        Listing(6, .cruiseNight, "The 2026 Import Cruise Nights", "Holbrook", "NY"),
        Listing(6, .carShow, "LI-NY Wednesday Night Cruise & Car Show", "Wading River", "NY"),
        Listing(6, .cruiseNight, "The Fabulous 50's & 60's Nostalgia Car Club Cruise Night", "Lake Grove", "NY"),
        Listing(6, .carShow, "The American Muscle Car Club Wednesday Night Meet", "Farmingdale", "NY"),
        Listing(6, .cruiseNight, "The Wednesday Night Cruise Night", "Garden City Park", "NY"),
        Listing(7, .cruiseNight, "Oakdale Thursday Night Car Meet", "Oakdale", "NY"),
        Listing(7, .cruiseNight, "The Park & Chill Tokyo Thursday Nights Car Meet", "Farmingville", "NY"),
        Listing(9, .cruiseNight, "The Big Apple Honor Flight Mission #6 Motorcycle Escort", "Flushing Meadows", "NY"),
        Listing(9, .cruiseNight, "The New Highway Boyz & Rusty Rats Cars & Coffee Meet-Up", "West Babylon", "NY"),
        Listing(9, .carShow, "Car Show at the Good Shepard Church", "Levittown", "NY"),
        Listing(9, .cruiseNight, "The 4th Annual PO Michael Ellis Memorial Ride", "Brooklyn", "NY"),
        Listing(9, .carShow, "The GTR/Skyline Day Car Show", "Lindenhurst", "NY"),
        Listing(9, .carShow, "The Saratoga Auto Museum Spring Car Show", "Saratoga Springs", "NY"),
        Listing(13, .cruiseNight, "Motorcycle Long Island Connect Bike Night", "Riverhead", "NY"),
        Listing(13, .carShow, "The Oasis R & N Home Classic Car Show", "Center Moriches", "NY"),
        Listing(13, .carShow, "The Franny Lew to Flushing Car Show & Cruise to Citi Field", "Flushing", "NY"),
        Listing(14, .cruiseNight, "The Latin Cruisers Car Club Thursday Night Cruise & Meet", "Yonkers", "NY"),
        Listing(16, .carShow, "The Kenny Marino Scholarship Fund Craft Fair & Swap", "Oceanside", "NY"),
        Listing(16, .carShow, "Annunciation Church Car Show", "Paramus", "NJ"),
        Listing(16, .carShow, "Pharoah's Car Club LI presents Pharoahfest 2026", "Calverton", "NY"),
        Listing(16, .carShow, "Monsignor Francis J. Dillon K of C 5th Annual Roy Martinosky Memorial Car Show", "Whitestone", "NY"),
        Listing(16, .carShow, "The Town of Babylon & LaFamiglia Cadillac Car Club Italian Food Festival and Car Display", "Lindenhurst", "NY"),
        Listing(16, .cruiseNight, "The Franny Lew Car Cruise & Block Party", "Flushing", "NY"),
        Listing(16, .carShow, "The LICCV Car Show", "Farmingdale", "NY"),
        Listing(16, .carShow, "East Williston Centennial Celebration Car Show", "East Williston", "NY"),
        Listing(16, .carShow, "The 11th Annual Wings & Wheels for Warriors Car Show", "Ellenville", "NY"),
        Listing(16, .carShow, "The Long Island Antique Power Association 1st Truck Pull", "Riverhead", "NY"),
        Listing(17, .cruiseNight, "The 1st Annual Karmic Grind Cars & Coffee Meet", "Oyster Bay", "NY"),
        Listing(17, .carShow, "The 53 Corvette Club's Annual Judged Corvette Car Show", "Milltown", "NJ"),
        Listing(17, .carShow, "The Town of Nesconset's Spring Fling Festival", "Nesconset", "NY"),
        Listing(17, .carShow, "Long Island Cars Car Show & Swap Meet", "St. James", "NY"),
        Listing(17, .carShow, "The LI & NYC Oldsmobile Club 49th Annual Spring Dust-Off 2026", "Merrick", "NY"),
        Listing(17, .carShow, "The Drive for Dana Foundation Car & Truck Show", "Lake Grove", "NY"),
        Listing(17, .carShow, "PNBOCES Career & Technical Education OPen House & Car Show", "Yorktown Heights", "NY"),
        Listing(17, .carShow, "The USMMA Regimental Activities NAFI Auto Show", "Kings Point", "NY"),
        Listing(17, .carShow, "Vicious Stangs of Long Island Presents the 3rd Annual Fords at the Park Car Show", "Glen Cove", "NY"),
        Listing(17, .carShow, "The Bayport Aerodrome Society's Vintage Wings & Wheels Show", "Bayport", "NY"),
        Listing(17, .carShow, "The Teamsters United Oz 2026 Perrone Fundraiser Car Show", "Port Washington", "NY"),
        Listing(17, .carShow, "The 500K Car Show", "Holbrook", "NY"),
        Listing(17, .carShow, "The 9th Annual Wheels for the Wheels Car Show", "Clinton", "NJ"),
        Listing(19, .cruiseNight, "Team Exit Tuesday Car Meet-Up", "Central Islip", "NY"),
        Listing(19, .carShow, "The Red, White & Boots Car Show and Music Event", "Bayville", "NY"),
        Listing(19, .carShow, "The St. Albans Veterans Show", "Jamaica", "NY"),
        Listing(21, .cruiseNight, "Thursday Night Bike Night", "Yaphank", "NY"),
        Listing(24, .carShow, "The 46th Annual All Buick Car Show", "Wantagh", "NY"),
        Listing(24, .carShow, "Z2 Motor Sports Season Opener Car Show", "New Britian", "CT"),
        Listing(24, .carShow, "The Car Show & Swap Meet", "Farmingville", "NY"),
        Listing(25, .cruiseNight, "The Baldwin Hot Rod Association of NY Memorial Day Car Parade", "Baldwin", "NY"),
        Listing(25, .cruiseNight, "LI Land Rovers Cars & Coffee Meet", "Melville", "NY"),
        Listing(25, .carShow, "The Hewlett-Woodmere Memorial Day Parade & Exotic Car Show", "Woodmere", "NY"),
        Listing(25, .carShow, "The Suffolk Stangs Car Club Mustang Monday Morning Meet", "Selden", "NY"),
        Listing(26, .cruiseNight, "The Oyster Bay Tuesday Cruise Night & Car Meet", "Oyster Bay", "NY"),
        Listing(28, .cruiseNight, "The Vicious Stangs Car Club Car Meet", "Levittown", "NY"),
        Listing(29, .carShow, "The Concours d' Elegance", "Greenwich", "CT"),
        Listing(30, .carShow, "The Concours De Sport", "Greenwich", "CT"),
        Listing(30, .cruiseNight, "The Twisted Circle Sound-off & Motorcycle Competition", "Calverton", "NY"),
        Listing(30, .carShow, "The LI Antique Power Association Spring Show & Plow Day", "Riverhead", "NY"),
        Listing(30, .carShow, "The Euro vs American Car Show", "Lindenhurst", "NY"),
        Listing(30, .cruiseNight, "The Long Island, NY Moose Riders Motorcycle Fundraising Ride", "Farmingville", "NY"),
        Listing(30, .carShow, "The Port Washington Street Fair & Car Display", "Port Washington", "NY"),
        Listing(30, .carShow, "Peconic Bay Car Club 2nd Annual Spring Dust-Off & Blessing of the Cars Show", "Riverhead", "NY"),
        Listing(30, .carShow, "The 2nd Annual Riverhead High School Car Show", "Riverhead", "NY"),
        Listing(30, .carShow, "Mother Cabrini 1st Annual Classic Car & Truck Show", "Coram", "NY"),
        Listing(30, .carShow, "The Long Beach High Scholl Annual Car Show", "Long Beach", "NY"),
        Listing(30, .carShow, "NCPD Mia's 2nd Birthday Fundraiser Car Show", "Saint James", "NY"),
        Listing(30, .cruiseNight, "The Rusty Rats & New Highway Boys Drive-In Movie Event", "West Babylon", "NY"),
        Listing(31, .carShow, "The 1st Annual Cars Care & Jeep Show", "Staten Island", "NY"),
        Listing(31, .carShow, "The Greenwich Concours d' Elegance", "Greenwich", "CT"),
        Listing(31, .carShow, "Paws of War 2026 Car Show", "Nesconset", "NY"),
        Listing(31, .carShow, "Long Island Power Association Spring Show & Plow Day", "Riverhead", "NY"),
        Listing(31, .cruiseNight, "The Tri-State Skyline Car Meet", "Holbrook", "NY"),
        Listing(31, .carShow, "The North Babylon Lions Club Annual Street Fair", "North Babylon", "NY"),
        Listing(31, .cruiseNight, "The Jackie De Luca, Kara Brooke Car Meet", "Westbury", "NY"),
        Listing(31, .cruiseNight, "The LICOA Summer Caravan Lunch-In", "Westhampton", "NY"),
        Listing(31, .carShow, "The American Muscle Car Club 2nd Semi Annual Charity Car Show", "Farmingdale", "NY")
    ]

    private struct Listing {
        let day: Int
        let type: EventType
        let title: String
        let city: String
        let state: String

        init(_ day: Int, _ type: EventType, _ title: String, _ city: String, _ state: String) {
            self.day = day
            self.type = type
            self.title = title
            self.city = city
            self.state = state
        }
    }

    private static let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = Locale(identifier: "en_US_POSIX")
        calendar.timeZone = TimeZone(identifier: "America/New_York") ?? .current
        return calendar
    }()

    private static func makeEvent(from listing: Listing) -> Event {
        let date = calendar.date(from: DateComponents(year: 2026, month: 5, day: listing.day)) ?? .now
        let venue = "\(listing.city) area"

        return Event(
            id: stableUUID(for: "vanderbilt|\(date.timeIntervalSince1970)|\(listing.title)|\(listing.city)|\(listing.state)"),
            type: listing.type,
            title: listing.title,
            date: date,
            rainDate: nil,
            venue: venue,
            address: "",
            city: listing.city,
            state: listing.state,
            zip: "",
            contactName: "Vanderbilt Cup Races",
            contactEmail: "",
            contactPhone: "",
            websiteURL: AppLinks.vanderbiltEvents.absoluteString,
            entryFee: "",
            showCarFee: "",
            hasVendors: listing.title.localizedCaseInsensitiveContains("swap") || listing.title.localizedCaseInsensitiveContains("fair"),
            notes: "Source: Vanderbilt Cup Races May 2026 events calendar. Events are subject to change; confirm details with the event host.",
            weatherSummary: "",
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: nil
        )
    }

    private static func stableUUID(for string: String) -> UUID {
        var upper: UInt64 = 0xcbf29ce484222325
        var lower: UInt64 = 0x84222325cbf29ce4

        for byte in string.utf8 {
            upper ^= UInt64(byte)
            upper &*= 0x100000001b3
            lower ^= UInt64(byte) << 1
            lower &*= 0x100000001b3
        }

        let hex = String(format: "%016llx%016llx", upper, lower)
        let uuidString = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: uuidString) ?? UUID()
    }
}

enum SampleData {
    private static let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = Locale(identifier: "en_US_POSIX")
        calendar.timeZone = TimeZone(identifier: "America/New_York") ?? .current
        return calendar
    }()

    static let events: [Event] = [
        Event(
            id: stableUUID(for: "long-island-spring-car-show"),
            type: .carShow,
            title: "Long Island Spring Car Show",
            date: makeDate(month: 3, day: 30, hour: 10),
            rainDate: makeDate(month: 3, day: 31, hour: 10),
            venue: "Town Square",
            address: "123 Main Street",
            city: "Riverhead",
            state: "NY",
            zip: "11901",
            contactName: "Long Island Car Show Team",
            contactEmail: "events@longislandcarshow.com",
            contactPhone: "6315551212",
            websiteURL: "https://www.longislandcarshow.com/",
            entryFee: "$10",
            showCarFee: "$20",
            hasVendors: true,
            notes: "Family-friendly show with awards, food trucks, and music.",
            weatherSummary: "Sunny, 68°",
            weatherDetail: "Event Day\nBright skies with mild wind.\nWind: 8 mph SW",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_fa5c9d40290242d0b2f2fcf4f6b37d80~mv2.jpg",
                "https://static.wixstatic.com/media/13f699_50f2a0d69c354a069b48c252f12d94b6~mv2.jpeg"
            ]
        ),
        Event(
            id: stableUUID(for: "friday-night-cruise-on-the-peconic"),
            type: .cruiseNight,
            title: "Friday Night Cruise on the Peconic",
            date: makeDate(month: 4, day: 1, hour: 18, minute: 30),
            rainDate: nil,
            venue: "Peconic Avenue Lot",
            address: "45 Peconic Ave",
            city: "Riverhead",
            state: "NY",
            zip: "11901",
            contactName: "Cruise Committee",
            contactEmail: "events@longislandcarshow.com",
            contactPhone: "6315553434",
            websiteURL: "https://www.longislandcarclubs.org/",
            entryFee: "Free",
            showCarFee: "Free",
            hasVendors: false,
            notes: "Bring classic cars, customs, and muscle cars. Spectators welcome.",
            weatherSummary: "Partly cloudy, 64°",
            weatherDetail: "Evening Cruise\nComfortable temperatures with a light breeze.\nWind: 6 mph S",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_ceb2f342c68c4ae2819dfa0fc7c0f580~mv2.jpeg",
                "https://static.wixstatic.com/media/13f699_3bccd9d0c22144429157064cd40ab663~mv2.jpeg"
            ]
        ),
        Event(
            id: stableUUID(for: "east-end-charity-classics"),
            type: .carShow,
            title: "East End Charity Classics",
            date: makeDate(month: 4, day: 6, hour: 11),
            rainDate: nil,
            venue: "County Fairgrounds",
            address: "77 Fairground Rd",
            city: "Flanders",
            state: "NY",
            zip: "11901",
            contactName: "Charity Classics",
            contactEmail: "events@longislandcarshow.com",
            contactPhone: "6315558888",
            websiteURL: "https://www.longislandcarclubs.org/",
            entryFee: "$5 spectators",
            showCarFee: "$15 entrants",
            hasVendors: true,
            notes: "Accessible layout with wider aisles and shaded seating areas.",
            weatherSummary: "Breezy, 70°",
            weatherDetail: "Show Day\nWarm afternoon with mixed clouds.\nWind: 11 mph W",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_065873e42526486fb09a722fb1e24870~mv2.jpeg",
                "https://static.wixstatic.com/media/13f699_0d65bd1d825e42aa9195de1073ad9dff~mv2.jpeg"
            ]
        )
    ]

    private static func makeDate(month: Int, day: Int, hour: Int, minute: Int = 0) -> Date {
        calendar.date(from: DateComponents(year: 2026, month: month, day: day, hour: hour, minute: minute)) ?? .now
    }

    private static func stableUUID(for string: String) -> UUID {
        var upper: UInt64 = 0xcbf29ce484222325
        var lower: UInt64 = 0x84222325cbf29ce4

        for byte in string.utf8 {
            upper ^= UInt64(byte)
            upper &*= 0x100000001b3
            lower ^= UInt64(byte) << 1
            lower &*= 0x100000001b3
        }

        let hex = String(format: "%016llx%016llx", upper, lower)
        let uuidString = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: uuidString) ?? UUID()
    }
}

// MARK: — Global navigation bar branding
// Called from LongIslandCarShowApp.init()

func applyGlobalNavigationBarBranding(accentColor: Color = AppTheme.brandGold) {
    let racingGreen = UIColor(red: 0.047, green: 0.122, blue: 0.078, alpha: 1)
    let cream       = UIColor(red: 0.929, green: 0.918, blue: 0.863, alpha: 1)
    // The bar is racing green in both themes, so the accent only gets to drive the
    // back button when it can actually be read against it — "Racing Green" itself,
    // the default, would otherwise be green-on-green.
    let uiAccent    = UIColor(AppTheme.navigationTint(for: accentColor))

    let titleFont = AppFontRegistry.font(
        named: AppFontRegistry.barlowCondensedExtraBold,
        size: 18,
        fallbackWeight: .semibold
    )
    let largeTitleFont = AppFontRegistry.font(
        named: AppFontRegistry.barlowCondensedBlack,
        size: 30,
        fallbackWeight: .bold
    )

    let appearance = UINavigationBarAppearance()
    appearance.configureWithOpaqueBackground()
    appearance.backgroundColor = racingGreen
    appearance.shadowColor = .clear
    appearance.titleTextAttributes      = [.foregroundColor: cream, .font: titleFont]
    appearance.largeTitleTextAttributes = [.foregroundColor: cream, .font: largeTitleFont]

    let backFont = AppFontRegistry.font(
        named: AppFontRegistry.barlowCondensedBold,
        size: 16,
        fallbackWeight: .semibold
    )
    let backAttrs: [NSAttributedString.Key: Any] = [.foregroundColor: uiAccent, .font: backFont]
    appearance.backButtonAppearance.normal.titleTextAttributes = backAttrs

    let backImage = UIImage(systemName: "chevron.left")
    appearance.setBackIndicatorImage(backImage, transitionMaskImage: backImage)

    UINavigationBar.appearance().standardAppearance   = appearance
    UINavigationBar.appearance().compactAppearance    = appearance
    UINavigationBar.appearance().scrollEdgeAppearance = appearance
    UINavigationBar.appearance().tintColor = uiAccent

    // Appearance proxies only reach bars created later, so update the live ones too.
    UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap(\.windows)
        .forEach { window in
            window.rootViewController?.view.applyToSubviews(ofType: UINavigationBar.self) { bar in
                bar.standardAppearance = appearance
                bar.compactAppearance = appearance
                bar.scrollEdgeAppearance = appearance
                bar.tintColor = uiAccent
                bar.setNeedsLayout()
            }
        }

    applyGlobalSelectionBranding(accentColor: accentColor)
}

/// Brands the selected state of segmented controls with the chosen accent.
///
/// Without this they fall back to the system's neutral grey — the one unthemed
/// surface in the app, and barely legible as "selected" on a dark background.
///
/// `UIAppearance` only reaches controls created *after* it is set, so this also
/// pushes the change onto any picker already on screen; otherwise switching accent
/// appears to do nothing until you navigate away and back.
func applyGlobalSelectionBranding(accentColor: Color = AppTheme.brandGold) {
    let fill = UIColor(AppTheme.selectionTint(for: accentColor))
    let selectedInk = UIColor(AppTheme.onSelectionColor(for: accentColor))
    let titleFont = AppFontRegistry.font(
        named: AppFontRegistry.barlowCondensedBold,
        size: 15,
        fallbackWeight: .semibold
    )
    let selectedAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: selectedInk, .font: titleFont
    ]
    let normalAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(AppTheme.ink), .font: titleFont
    ]

    let appearance = UISegmentedControl.appearance()
    appearance.selectedSegmentTintColor = fill
    appearance.setTitleTextAttributes(selectedAttributes, for: .selected)
    appearance.setTitleTextAttributes(normalAttributes, for: .normal)

    UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap(\.windows)
        .forEach { window in
            window.rootViewController?.view.applyToSubviews(ofType: UISegmentedControl.self) { control in
                control.selectedSegmentTintColor = fill
                control.setTitleTextAttributes(selectedAttributes, for: .selected)
                control.setTitleTextAttributes(normalAttributes, for: .normal)
                control.setNeedsLayout()
            }
        }
}

private extension UIView {
    func applyToSubviews<T: UIView>(ofType type: T.Type, _ apply: (T) -> Void) {
        if let view = self as? T {
            apply(view)
        }

        for subview in subviews {
            subview.applyToSubviews(ofType: type, apply)
        }
    }
}

// MARK: — TOCNYS Events
// Tesla Owners Club New York State — 2026 upcoming events
// Source: tocnys.org/events

@MainActor
enum TOCNYSEvents {
    static var events: [Event] { listings.map(makeEvent) }

    private struct Listing {
        let month: Int; let day: Int; let hour: Int; let minute: Int
        let type: EventType; let title: String
        let venue: String; let address: String; let city: String; let state: String
        let notes: String
        init(_ month: Int, _ day: Int, hour: Int = 9, minute: Int = 0,
             _ type: EventType, _ title: String, _ venue: String,
             _ address: String = "", _ city: String, _ state: String = "NY",
             notes: String = "") {
            self.month = month; self.day = day; self.hour = hour; self.minute = minute
            self.type = type; self.title = title; self.venue = venue
            self.address = address; self.city = city; self.state = state; self.notes = notes
        }
    }

    private static let listings: [Listing] = [
        Listing(4, 18, hour: 9, minute: 30, .carShow,
                "Tesla Owners Club & Veterans 5K for Charity",
                "Tesla Smithtown", "", "Smithtown",
                notes: "Charity 5K run/walk benefitting Island Harvest and EAC. Open to Tesla owners, veterans, and the public. Hosted by TOCNYS Long Island."),

        Listing(5, 2, hour: 10, .carShow,
                "Drive Electric Earth Day & Arbor Day Event",
                "Finger Lakes Region", "", "Finger Lakes",
                notes: "Annual Earth Day Drive Electric Event and Arbor Day plant give-away. EV demonstrations and education. Hosted by TOCNYS Finger Lakes. 10am–2pm."),

        Listing(5, 30, hour: 9, .carShow,
                "Saratoga Automobile Museum Spring Auto Show",
                "Saratoga Automobile Museum", "110 Avenue of the Pines", "Saratoga Springs",
                notes: "Join TOCNYS at the Saratoga Spring Auto Show. Register your Tesla or EV, showcase it on the lawn. 9am–2pm. Hosted by TOCNYS Capital Region."),

        Listing(7, 22, hour: 14, .cruiseNight,
                "TOCNYS 6th Annual Camping Trip — Watkins Glen",
                "Watkins Glen KOA", "1710 KOA Dr", "Watkins Glen",
                notes: "Multi-day camping trip for TOCNYS members and guests. July 22–26, 2026. All EVs welcome. Statewide TOCNYS event."),
    ]

    private static let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.locale   = Locale(identifier: "en_US_POSIX")
        c.timeZone = TimeZone(identifier: "America/New_York") ?? .current
        return c
    }()

    private static func makeEvent(from l: Listing) -> Event {
        let date = calendar.date(from: DateComponents(
            year: 2026, month: l.month, day: l.day, hour: l.hour, minute: l.minute)) ?? .now
        let notes = [l.notes, "Source: Tesla Owners Club New York State (tocnys.org). Confirm details at tocnys.org/events."]
            .filter { !$0.isEmpty }.joined(separator: "\n")
        return Event(
            id: stableUUID(for: "tocnys|\(date.timeIntervalSince1970)|\(l.title)|\(l.city)|\(l.state)"),
            type: l.type, title: l.title, date: date, rainDate: nil,
            venue: l.venue, address: l.address, city: l.city, state: l.state, zip: "",
            contactName: "Tesla Owners Club New York State", contactEmail: "",
            contactPhone: "", websiteURL: "https://www.tocnys.org/events",
            entryFee: "", showCarFee: "", hasVendors: false,
            notes: notes, weatherSummary: "", weatherDetail: nil,
            latitude: nil, longitude: nil, photoURLs: nil)
    }

    private static func stableUUID(for string: String) -> UUID {
        var upper: UInt64 = 0xcbf29ce484222325
        var lower: UInt64 = 0x84222325cbf29ce4
        for byte in string.utf8 {
            upper ^= UInt64(byte); upper &*= 0x100000001b3
            lower ^= UInt64(byte) << 1; lower &*= 0x100000001b3
        }
        let hex = String(format: "%016llx%016llx", upper, lower)
        let u = "\(hex.prefix(8))-\(hex.dropFirst(8).prefix(4))-\(hex.dropFirst(12).prefix(4))-\(hex.dropFirst(16).prefix(4))-\(hex.dropFirst(20).prefix(12))"
        return UUID(uuidString: u) ?? UUID()
    }
}
