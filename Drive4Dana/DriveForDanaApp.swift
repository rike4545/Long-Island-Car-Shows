import Combine
import AppTrackingTransparency
import CryptoKit
import EventKit
import GoogleMobileAds
import ImageIO
import SwiftUI
import UIKit
import UserNotifications

enum AppLinks {
    static let website = URL(string: "https://www.drivefordana.org/")!
    static let donate = URL(string: "https://www.zeffy.com/en-US/donation-form/78541d04-41af-47eb-ba42-033f70c53097")!
    static let facebook = URL(string: "https://www.facebook.com/drivefordana/")!
    static let instagram = URL(string: "https://www.instagram.com/drive_for_dana/")!
    static let googleCalendarEmbed = URL(string: "https://calendar.google.com/calendar/embed?src=0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399%40group.calendar.google.com&ctz=America%2FNew_York")!
    static let googleCalendarFeed = URL(string: "https://calendar.google.com/calendar/ical/0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399@group.calendar.google.com/public/basic.ics")!
}

enum AdMobConfig {
    static let appID = "ca-app-pub-9917450718827221~3064348546"
    static let liveBannerAdUnitID = "ca-app-pub-9917450718827221/1258244608"
    static let testBannerAdUnitID = "ca-app-pub-3940256099942544/2435281174"

    static var bannerAdUnitID: String {
#if DEBUG
        testBannerAdUnitID
#else
        liveBannerAdUnitID
#endif
    }
}

enum AppTheme {
    static let brandRed = Color(red: 0.788, green: 0.137, blue: 0.180)
    static let brandRedDark = Color(red: 0.463, green: 0.071, blue: 0.106)
    static let brandGold = Color(red: 0.863, green: 0.690, blue: 0.310)
    static let brandRedSoft = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.250, green: 0.110, blue: 0.125, alpha: 1)
            : UIColor(red: 0.984, green: 0.941, blue: 0.945, alpha: 1)
    })
    static let brandRedSurface = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.145, green: 0.085, blue: 0.095, alpha: 1)
            : UIColor(red: 0.996, green: 0.974, blue: 0.976, alpha: 1)
    })
    static let brandRedBorder = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.410, green: 0.250, blue: 0.275, alpha: 1)
            : UIColor(red: 0.878, green: 0.747, blue: 0.765, alpha: 1)
    })
    static let warmPaper = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.090, green: 0.075, blue: 0.080, alpha: 1)
            : UIColor(red: 0.998, green: 0.992, blue: 0.987, alpha: 1)
    })
    static let elevatedSurface = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.130, green: 0.115, blue: 0.120, alpha: 1)
            : .white
    })
    static let elevatedSurfaceSoft = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.170, green: 0.145, blue: 0.155, alpha: 0.96)
            : UIColor(white: 1.0, alpha: 0.92)
    })
    static let calloutSurface = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.190, green: 0.130, blue: 0.145, alpha: 0.92)
            : UIColor(white: 1.0, alpha: 0.85)
    })
    static let actionSurface = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.165, green: 0.115, blue: 0.130, alpha: 0.98)
            : UIColor(red: 0.995, green: 0.965, blue: 0.968, alpha: 1)
    })
    static let actionSurfaceStrong = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.215, green: 0.130, blue: 0.150, alpha: 0.98)
            : UIColor(red: 0.972, green: 0.902, blue: 0.912, alpha: 1)
    })
    static let ink = Color(uiColor: UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(red: 0.965, green: 0.940, blue: 0.945, alpha: 1)
            : UIColor(red: 0.192, green: 0.106, blue: 0.122, alpha: 1)
    })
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
                ? [warmPaper, Color.black.opacity(0.92), brandRedSoft.opacity(0.68)]
                : [warmPaper, Color.white, brandRedSoft.opacity(0.55)],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    static func cardShadow(for colorScheme: ColorScheme) -> Color {
        colorScheme == .dark ? .black.opacity(0.26) : brandRed.opacity(0.12)
    }
}

struct BrandBannerView: View {
    var body: some View {
        Image("BrandBanner")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(AppTheme.brandRedBorder, lineWidth: 1)
            )
            .accessibilityHidden(true)
    }
}

struct ScreenIntroCard: View {
    let eyebrow: String
    let title: String
    let message: String
    let systemImage: String

    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        GeometryReader { proxy in
            let compact = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)

            ViewThatFits(in: .horizontal) {
                introContent(compact: compact, stacked: false)
                introContent(compact: compact, stacked: true)
            }
        }
        .frame(minHeight: dynamicTypeSize.isAccessibilitySize ? 170 : 118)
        .padding(dynamicTypeSize.isAccessibilitySize ? 16 : 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 18, y: 8)
    }

    @ViewBuilder
    private func introContent(compact: Bool, stacked: Bool) -> some View {
        let iconSize: CGFloat = compact ? 38 : 42
        let spacing: CGFloat = compact ? 12 : 14

        Group {
            if stacked {
                VStack(alignment: .leading, spacing: spacing) {
                    introIcon(size: iconSize)
                    introText
                }
            } else {
                HStack(alignment: .top, spacing: spacing) {
                    introIcon(size: iconSize)
                    introText
                }
            }
        }
    }

    private func introIcon(size: CGFloat) -> some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [AppTheme.brandRed, AppTheme.brandGold],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Image(systemName: systemImage)
                .font(.headline.weight(.bold))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }

    private var introText: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(eyebrow.uppercased())
                .font(.caption.weight(.bold))
                .foregroundStyle(AppTheme.brandRedDark)

            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(AppTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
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

enum DevicePermissionKind: String, CaseIterable, Identifiable {
    case calendar
    case notifications
    case tracking

    var id: String { rawValue }

    var title: String {
        switch self {
        case .calendar: return "Calendar"
        case .notifications: return "Notifications"
        case .tracking: return "Tracking"
        }
    }

    var systemImage: String {
        switch self {
        case .calendar: return "calendar"
        case .notifications: return "bell.badge"
        case .tracking: return "hand.raised.app"
        }
    }

    var summary: String {
        switch self {
        case .calendar:
            return "Save approved event dates directly to the device calendar."
        case .notifications:
            return "Allow reminders and review workflow alerts when notification features are enabled."
        case .tracking:
            return "Controls ad measurement for AdMob and related privacy settings."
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

private enum AdminAccessError: LocalizedError {
    case invalidCredentials
    case nonAdminAccount
    case weakPasscode
    case passcodesDoNotMatch
    case incorrectPasscode

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "The email or password was not accepted by Firebase."
        case .nonAdminAccount:
            return "This account is signed in, but it is not on the admin allowlist for coordinator access."
        case .weakPasscode:
            return "Use a passcode with at least 4 digits."
        case .passcodesDoNotMatch:
            return "The passcode confirmation does not match."
        case .incorrectPasscode:
            return "That passcode is incorrect."
        }
    }
}

private struct FirebaseAdminAccount {
    let email: String
    let idToken: String
}

private enum FirebaseAdminAuthService {
    private static let allowedEmails: Set<String> = ["carrollbh@gmail.com"]
    private static let allowedDomains: Set<String> = []

    private struct SignInResponse: Decodable {
        let email: String
        let idToken: String
    }

    private struct SignInRequest: Encodable {
        let email: String
        let password: String
        let returnSecureToken = true
    }

    static func signIn(email: String, password: String) async throws -> FirebaseAdminAccount {
        guard let config = FirebaseRuntimeConfig.load() else {
            throw SubmissionWorkflowError.notConfigured
        }

        var request = URLRequest(url: URL(string: "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=\(config.apiKey)")!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(SignInRequest(email: email, password: password))

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode),
              let signInResponse = try? JSONDecoder().decode(SignInResponse.self, from: data) else {
            throw AdminAccessError.invalidCredentials
        }

        guard isAllowedAdmin(email: signInResponse.email) else {
            throw AdminAccessError.nonAdminAccount
        }

        return FirebaseAdminAccount(email: signInResponse.email, idToken: signInResponse.idToken)
    }

    private static func isAllowedAdmin(email: String) -> Bool {
        let normalized = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if allowedEmails.contains(normalized) {
            return true
        }

        guard let domain = normalized.split(separator: "@").last.map(String.init) else {
            return false
        }

        return allowedDomains.contains(domain)
    }
}

@MainActor
final class AdminAccessController: ObservableObject {
    private static let passcodeHashKey = "dfd.adminPasscodeHash"

    @Published private(set) var signedInEmail: String?
    @Published private(set) var isCoordinatorUnlocked = false
    @Published private(set) var isSigningIn = false

    var isSignedIn: Bool {
        signedInEmail != nil
    }

    var hasPasscode: Bool {
        storedPasscodeHash != nil
    }

    var canAccessCoordinator: Bool {
        isSignedIn && isCoordinatorUnlocked
    }

    func signIn(email: String, password: String) async throws {
        isSigningIn = true
        defer { isSigningIn = false }

        let account = try await FirebaseAdminAuthService.signIn(email: email, password: password)
        signedInEmail = account.email
        isCoordinatorUnlocked = !hasPasscode
        _ = account.idToken
    }

    func signOut() {
        signedInEmail = nil
        isCoordinatorUnlocked = false
    }

    func setPasscode(_ passcode: String, confirmation: String) throws {
        let normalized = normalizedPasscode(passcode)
        let confirmed = normalizedPasscode(confirmation)
        guard normalized.count >= 4 else {
            throw AdminAccessError.weakPasscode
        }
        guard normalized == confirmed else {
            throw AdminAccessError.passcodesDoNotMatch
        }

        UserDefaults.standard.set(hash(normalized), forKey: Self.passcodeHashKey)
        isCoordinatorUnlocked = isSignedIn
    }

    func unlock(with passcode: String) throws {
        let normalized = normalizedPasscode(passcode)
        guard let storedPasscodeHash, hash(normalized) == storedPasscodeHash else {
            throw AdminAccessError.incorrectPasscode
        }

        isCoordinatorUnlocked = true
    }

    func lock() {
        if hasPasscode {
            isCoordinatorUnlocked = false
        }
    }

    private var storedPasscodeHash: String? {
        UserDefaults.standard.string(forKey: Self.passcodeHashKey)
    }

    private func normalizedPasscode(_ value: String) -> String {
        value.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func hash(_ passcode: String) -> String {
        let digest = SHA256.hash(data: Data(passcode.utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }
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

        let trackingStatus = ATTrackingManager.trackingAuthorizationStatus
        states[.tracking] = DevicePermissionState(
            kind: .tracking,
            status: trackingStatus.permissionStatus,
            detail: trackingStatus.detailText
        )
    }

    func request(_ kind: DevicePermissionKind) async {
        switch kind {
        case .calendar:
            _ = try? await EventCalendarService.requestAccess()
        case .notifications:
            _ = try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
        case .tracking:
            if #available(iOS 14, *) {
                _ = await ATTrackingManager.requestTrackingAuthorization()
            }
        }

        await refresh()
    }

    func state(for kind: DevicePermissionKind) -> DevicePermissionState {
        states[kind] ?? DevicePermissionState(kind: kind, status: .notDetermined, detail: kind.summary)
    }
}

private extension EKAuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .notDetermined:
            return .notDetermined
        case .fullAccess, .writeOnly:
            return .allowed
        case .restricted:
            return .limited
        case .denied:
            return .denied
        @unknown default:
            return .unavailable
        }
    }

    var detailText: String {
        switch self {
        case .notDetermined:
            return "This has not been requested yet."
        case .fullAccess, .writeOnly:
            return "Event dates can be saved to the Calendar app."
        case .restricted:
            return "Calendar access is restricted on this device."
        case .denied:
            return "Calendar access is off. You can re-enable it in the Settings app."
        @unknown default:
            return "Calendar status could not be read right now."
        }
    }
}

private extension UNAuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .notDetermined:
            return .notDetermined
        case .authorized, .provisional, .ephemeral:
            return .allowed
        case .denied:
            return .denied
        @unknown default:
            return .unavailable
        }
    }

    var detailText: String {
        switch self {
        case .notDetermined:
            return "Notifications have not been requested yet."
        case .authorized:
            return "Notifications are fully allowed for this app."
        case .provisional:
            return "Notifications are allowed quietly."
        case .ephemeral:
            return "Notifications are available temporarily."
        case .denied:
            return "Notifications are off. Open the Settings app to change them."
        @unknown default:
            return "Notification status could not be read right now."
        }
    }
}

private extension ATTrackingManager.AuthorizationStatus {
    var permissionStatus: DevicePermissionStatus {
        switch self {
        case .notDetermined:
            return .notDetermined
        case .authorized:
            return .allowed
        case .restricted:
            return .limited
        case .denied:
            return .denied
        @unknown default:
            return .unavailable
        }
    }

    var detailText: String {
        switch self {
        case .notDetermined:
            return "Tracking permission has not been requested yet."
        case .authorized:
            return "Tracking is allowed for ad measurement."
        case .restricted:
            return "Tracking is restricted on this device."
        case .denied:
            return "Tracking is off. Open the Settings app to change it."
        @unknown default:
            return "Tracking status could not be read right now."
        }
    }
}

@main
struct DriveForDanaApp: App {
    @StateObject private var store = EventStore()
    @StateObject private var adminAccess = AdminAccessController()
    @AppStorage("dfd.appearanceMode") private var appearanceModeRaw = AppearanceMode.system.rawValue
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.scenePhase) private var scenePhase

    init() {
        MobileAds.shared.start()
    }

    private var appearanceMode: AppearanceMode {
        AppearanceMode(rawValue: appearanceModeRaw) ?? .system
    }

    private var effectiveColorScheme: ColorScheme {
        appearanceMode.preferredColorScheme ?? colorScheme
    }

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background {
                    AppTheme.pageGradient(for: effectiveColorScheme)
                        .ignoresSafeArea()
                }
                .background(AppTheme.warmPaper)
                .preferredColorScheme(appearanceMode.preferredColorScheme)
                .environmentObject(store)
                .environmentObject(adminAccess)
                .tint(AppTheme.brandRed)
                .task {
                    await store.bootstrap()
                }
                .onChange(of: scenePhase) { _, newPhase in
                    if newPhase != .active {
                        adminAccess.lock()
                    }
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
        case .cruiseNight: return "sparkles"
        }
    }
}

struct Event: Identifiable, Codable, Hashable {
    let id: UUID
    var type: EventType
    var title: String
    var date: Date
    var rainDate: Date?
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

    var fullAddress: String {
        [address, city, state, zip]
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
}

struct EventSubmission: Codable, Hashable {
    var title: String = ""
    var type: EventType = .carShow
    var date: Date = .now
    var rainDate: Date = .now
    var hasRainDate: Bool = false
    var venue: String = ""
    var address: String = ""
    var city: String = ""
    var state: String = "NY"
    var zip: String = ""
    var contactName: String = ""
    var contactEmail: String = ""
    var contactPhone: String = ""
    var websiteURL: String = ""
    var entryFee: String = ""
    var showCarFee: String = ""
    var hasVendors: Bool = false
    var weatherSummary: String = ""
    var notes: String = ""
    var photoURLsText: String = ""
    var editRequestNotes: String = ""
    var honeypot: String = ""

    var attachedPhotoURLs: [String] {
        photoURLsText
            .components(separatedBy: CharacterSet(charactersIn: ",\n"))
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }

    func asEvent(id: UUID = UUID()) -> Event {
        Event(
            id: id,
            type: type,
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            date: date,
            rainDate: hasRainDate ? rainDate : nil,
            venue: venue.trimmingCharacters(in: .whitespacesAndNewlines),
            address: address.trimmingCharacters(in: .whitespacesAndNewlines),
            city: city.trimmingCharacters(in: .whitespacesAndNewlines),
            state: state.trimmingCharacters(in: .whitespacesAndNewlines),
            zip: zip.trimmingCharacters(in: .whitespacesAndNewlines),
            contactName: contactName.trimmingCharacters(in: .whitespacesAndNewlines),
            contactEmail: contactEmail.trimmingCharacters(in: .whitespacesAndNewlines),
            contactPhone: contactPhone.trimmingCharacters(in: .whitespacesAndNewlines),
            websiteURL: websiteURL.trimmingCharacters(in: .whitespacesAndNewlines),
            entryFee: entryFee.trimmingCharacters(in: .whitespacesAndNewlines),
            showCarFee: showCarFee.trimmingCharacters(in: .whitespacesAndNewlines),
            hasVendors: hasVendors,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines),
            weatherSummary: weatherSummary.trimmingCharacters(in: .whitespacesAndNewlines),
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: attachedPhotoURLs.isEmpty ? nil : attachedPhotoURLs
        )
    }
}

enum SubmissionReviewStatus: String, Codable, CaseIterable, Identifiable {
    case pending
    case needsChanges
    case approved
    case rejected

    var id: String { rawValue }

    var title: String {
        switch self {
        case .pending:
            return "Pending"
        case .needsChanges:
            return "Needs Changes"
        case .approved:
            return "Approved"
        case .rejected:
            return "Rejected"
        }
    }

    var symbol: String {
        switch self {
        case .pending:
            return "clock.badge.questionmark"
        case .needsChanges:
            return "arrow.uturn.backward.circle"
        case .approved:
            return "checkmark.seal.fill"
        case .rejected:
            return "xmark.octagon.fill"
        }
    }
}

enum SubmissionReviewAction: String, Codable, CaseIterable, Identifiable {
    case approve
    case requestChanges
    case reject

    var id: String { rawValue }

    var title: String {
        switch self {
        case .approve:
            return "Approve"
        case .requestChanges:
            return "Request Changes"
        case .reject:
            return "Reject"
        }
    }

    var resultStatus: SubmissionReviewStatus {
        switch self {
        case .approve:
            return .approved
        case .requestChanges:
            return .needsChanges
        case .reject:
            return .rejected
        }
    }

    var requiresNotes: Bool {
        self != .approve
    }
}

struct SubmissionReviewEntry: Identifiable, Codable, Hashable {
    let id: UUID
    let action: SubmissionReviewAction
    let reviewerName: String
    let notes: String
    let createdAt: Date

    init(
        id: UUID = UUID(),
        action: SubmissionReviewAction,
        reviewerName: String,
        notes: String,
        createdAt: Date = .now
    ) {
        self.id = id
        self.action = action
        self.reviewerName = reviewerName
        self.notes = notes
        self.createdAt = createdAt
    }
}

enum SubmissionDeliveryStatus: String, Codable {
    case queuedLocally
    case deliveredToBackend
}

enum EmailVerificationStatus: String, Codable {
    case pending
    case verified
}

struct ModeratedEventSubmission: Identifiable, Codable, Hashable {
    let id: UUID
    var createdAt: Date
    var reviewedAt: Date?
    var status: SubmissionReviewStatus
    var submission: EventSubmission
    var approvedEvent: Event?
    var moderationNotes: String
    var attachedPhotoURLs: [String]
    var deliveryStatus: SubmissionDeliveryStatus
    var remoteID: String?
    var emailVerificationStatus: EmailVerificationStatus
    var reviewerName: String
    var reviewerNotes: String
    var reviewHistory: [SubmissionReviewEntry]

    private enum CodingKeys: String, CodingKey {
        case id
        case createdAt
        case reviewedAt
        case status
        case submission
        case approvedEvent
        case moderationNotes
        case attachedPhotoURLs
        case deliveryStatus
        case remoteID
        case emailVerificationStatus
        case reviewerName
        case reviewerNotes
        case reviewHistory
    }

    var title: String {
        submission.title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var venue: String {
        submission.venue.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var contactEmail: String {
        submission.contactEmail.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var latestReviewEntry: SubmissionReviewEntry? {
        reviewHistory.max(by: { $0.createdAt < $1.createdAt })
    }

    static func pending(from submission: EventSubmission) -> ModeratedEventSubmission {
        ModeratedEventSubmission(
            id: UUID(),
            createdAt: .now,
            reviewedAt: nil,
            status: .pending,
            submission: submission,
            approvedEvent: nil,
            moderationNotes: submission.editRequestNotes.trimmingCharacters(in: .whitespacesAndNewlines),
            attachedPhotoURLs: submission.attachedPhotoURLs,
            deliveryStatus: .queuedLocally,
            remoteID: nil,
            emailVerificationStatus: .pending,
            reviewerName: "",
            reviewerNotes: "",
            reviewHistory: []
        )
    }

    static func approved(from event: Event) -> ModeratedEventSubmission {
        let legacySubmission = EventSubmission(
            title: event.title,
            type: event.type,
            date: event.date,
            rainDate: event.rainDate ?? event.date,
            hasRainDate: event.rainDate != nil,
            venue: event.venue,
            address: event.address,
            city: event.city,
            state: event.state,
            zip: event.zip,
            contactName: event.contactName,
            contactEmail: event.contactEmail,
            contactPhone: event.contactPhone,
            websiteURL: event.websiteURL,
            entryFee: event.entryFee,
            showCarFee: event.showCarFee,
            hasVendors: event.hasVendors,
            weatherSummary: event.weatherSummary,
            notes: event.notes,
            photoURLsText: (event.photoURLs ?? []).joined(separator: "\n")
        )

        return ModeratedEventSubmission(
            id: UUID(),
            createdAt: .now,
            reviewedAt: .now,
            status: .approved,
            submission: legacySubmission,
            approvedEvent: event,
            moderationNotes: "",
            attachedPhotoURLs: event.photoURLs ?? [],
            deliveryStatus: .queuedLocally,
            remoteID: nil,
            emailVerificationStatus: .verified,
            reviewerName: "Imported",
            reviewerNotes: "",
            reviewHistory: [
                SubmissionReviewEntry(
                    action: .approve,
                    reviewerName: "Imported",
                    notes: "Migrated from a previously approved event."
                )
            ]
        )
    }

    init(
        id: UUID,
        createdAt: Date,
        reviewedAt: Date?,
        status: SubmissionReviewStatus,
        submission: EventSubmission,
        approvedEvent: Event?,
        moderationNotes: String,
        attachedPhotoURLs: [String],
        deliveryStatus: SubmissionDeliveryStatus,
        remoteID: String?,
        emailVerificationStatus: EmailVerificationStatus,
        reviewerName: String,
        reviewerNotes: String,
        reviewHistory: [SubmissionReviewEntry]
    ) {
        self.id = id
        self.createdAt = createdAt
        self.reviewedAt = reviewedAt
        self.status = status
        self.submission = submission
        self.approvedEvent = approvedEvent
        self.moderationNotes = moderationNotes
        self.attachedPhotoURLs = attachedPhotoURLs
        self.deliveryStatus = deliveryStatus
        self.remoteID = remoteID
        self.emailVerificationStatus = emailVerificationStatus
        self.reviewerName = reviewerName
        self.reviewerNotes = reviewerNotes
        self.reviewHistory = reviewHistory
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        createdAt = try container.decode(Date.self, forKey: .createdAt)
        reviewedAt = try container.decodeIfPresent(Date.self, forKey: .reviewedAt)
        status = try container.decodeIfPresent(SubmissionReviewStatus.self, forKey: .status) ?? .pending
        submission = try container.decode(EventSubmission.self, forKey: .submission)
        approvedEvent = try container.decodeIfPresent(Event.self, forKey: .approvedEvent)
        moderationNotes = try container.decodeIfPresent(String.self, forKey: .moderationNotes) ?? ""
        attachedPhotoURLs = try container.decodeIfPresent([String].self, forKey: .attachedPhotoURLs) ?? submission.attachedPhotoURLs
        deliveryStatus = try container.decodeIfPresent(SubmissionDeliveryStatus.self, forKey: .deliveryStatus) ?? .queuedLocally
        remoteID = try container.decodeIfPresent(String.self, forKey: .remoteID)
        emailVerificationStatus = try container.decodeIfPresent(EmailVerificationStatus.self, forKey: .emailVerificationStatus) ?? .pending
        reviewerName = try container.decodeIfPresent(String.self, forKey: .reviewerName) ?? ""
        reviewerNotes = try container.decodeIfPresent(String.self, forKey: .reviewerNotes) ?? ""
        reviewHistory = try container.decodeIfPresent([SubmissionReviewEntry].self, forKey: .reviewHistory) ?? []
    }
}

private struct GoogleCalendarService {
    static func fetchEvents() async throws -> [Event] {
        let (data, _) = try await URLSession.shared.data(from: AppLinks.googleCalendarFeed)
        return GoogleCalendarParser.parseEvents(from: data)
    }
}

private struct SubmissionReceipt {
    let deliveryStatus: SubmissionDeliveryStatus
    let remoteID: String?
}

private enum SubmissionWorkflowError: LocalizedError {
    case invalidEmail
    case tooManyRecentSubmissions
    case spamDetected
    case backendRejected
    case notConfigured

    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            return "Enter a valid contact email before submitting."
        case .tooManyRecentSubmissions:
            return "Too many submissions were sent recently. Please wait a bit and try again."
        case .spamDetected:
            return "This submission was blocked by the spam filter."
        case .backendRejected:
            return "Firebase rejected this event submission."
        case .notConfigured:
            return "Firebase is not configured for this build yet."
        }
    }
}

private struct FirebaseRuntimeConfig {
    let projectID: String
    let apiKey: String

    private static let fallbackProjectID = "drivefordana-6f8a8"
    private static let fallbackAPIKey = "AIzaSyA0ZcopY7erfyCgLl6jFY44ARC-tBzC3wU"
    private static let cachedConfig: FirebaseRuntimeConfig = {
        guard let url = Bundle.main.url(forResource: "GoogleService-Info", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
              let projectID = plist["PROJECT_ID"] as? String,
              let apiKey = plist["API_KEY"] as? String else {
            return FirebaseRuntimeConfig(
                projectID: fallbackProjectID,
                apiKey: fallbackAPIKey
            )
        }

        return FirebaseRuntimeConfig(projectID: projectID, apiKey: apiKey)
    }()

    static func load() -> FirebaseRuntimeConfig? {
        cachedConfig
    }
}

private enum SubmissionPayloadCodec {
    static func string<T: Encodable>(from value: T) throws -> String {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .millisecondsSince1970
        let data = try encoder.encode(value)
        guard let string = String(data: data, encoding: .utf8) else {
            throw SubmissionWorkflowError.backendRejected
        }
        return string
    }

    static func decode<T: Decodable>(_ type: T.Type, from string: String) throws -> T {
        guard let data = string.data(using: .utf8) else {
            throw SubmissionWorkflowError.backendRejected
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .millisecondsSince1970
        return try decoder.decode(T.self, from: data)
    }
}

private enum PendingSubmissionService {
    private static let collectionName = "pending_submissions"

    private struct FirestoreListResponse: Decodable {
        let documents: [FirestoreDocument]?
    }

    private struct FirestoreDocument: Decodable {
        let name: String
        let fields: [String: FirestoreValue]
    }

    private struct FirestoreWriteRequest: Encodable {
        let fields: [String: FirestoreValue]
    }

    private enum FirestoreValue: Codable {
        case string(String)
        case integer(Int64)
        case boolean(Bool)

        private enum CodingKeys: String, CodingKey {
            case stringValue
            case integerValue
            case booleanValue
        }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            if let value = try container.decodeIfPresent(String.self, forKey: .stringValue) {
                self = .string(value)
            } else if let value = try container.decodeIfPresent(String.self, forKey: .integerValue),
                      let integer = Int64(value) {
                self = .integer(integer)
            } else if let value = try container.decodeIfPresent(Bool.self, forKey: .booleanValue) {
                self = .boolean(value)
            } else {
                throw SubmissionWorkflowError.backendRejected
            }
        }

        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            switch self {
            case .string(let value):
                try container.encode(value, forKey: .stringValue)
            case .integer(let value):
                try container.encode(String(value), forKey: .integerValue)
            case .boolean(let value):
                try container.encode(value, forKey: .booleanValue)
            }
        }
    }

    static func submit(_ pendingSubmission: ModeratedEventSubmission) async throws -> SubmissionReceipt {
        guard let config = FirebaseRuntimeConfig.load() else {
            return SubmissionReceipt(deliveryStatus: .queuedLocally, remoteID: nil)
        }

        let documentID = pendingSubmission.id.uuidString
        var firestoreSubmission = pendingSubmission
        firestoreSubmission.remoteID = documentID
        firestoreSubmission.deliveryStatus = .deliveredToBackend
        try await write(firestoreSubmission, config: config, documentID: documentID)

        return SubmissionReceipt(deliveryStatus: .deliveredToBackend, remoteID: documentID)
    }

    static func fetchAll() async throws -> [ModeratedEventSubmission] {
        guard let config = FirebaseRuntimeConfig.load() else {
            return []
        }

        let url = collectionURL(config: config)
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SubmissionWorkflowError.backendRejected
        }

        let decodedResponse = try JSONDecoder().decode(FirestoreListResponse.self, from: data)
        let documents = decodedResponse.documents ?? []

        return try documents.compactMap { document in
            guard case .string(let payload)? = document.fields["payload"] else { return nil }
            var decoded = try SubmissionPayloadCodec.decode(ModeratedEventSubmission.self, from: payload)
            decoded.remoteID = documentID(from: document.name)
            if decoded.status == .approved, decoded.approvedEvent == nil {
                decoded.approvedEvent = decoded.submission.asEvent(id: decoded.id)
                decoded.approvedEvent?.photoURLs = decoded.attachedPhotoURLs.isEmpty ? nil : decoded.attachedPhotoURLs
            }
            return decoded
        }
        .sorted { $0.createdAt > $1.createdAt }
    }

    static func saveReview(_ submission: ModeratedEventSubmission) async throws {
        guard let config = FirebaseRuntimeConfig.load() else {
            throw SubmissionWorkflowError.notConfigured
        }

        let documentID = submission.remoteID ?? submission.id.uuidString
        var updatedSubmission = submission
        updatedSubmission.remoteID = documentID
        try await write(updatedSubmission, config: config, documentID: documentID)
    }

    static func saveSubmission(_ submission: ModeratedEventSubmission) async throws -> SubmissionReceipt {
        guard let config = FirebaseRuntimeConfig.load() else {
            return SubmissionReceipt(deliveryStatus: .queuedLocally, remoteID: submission.remoteID)
        }

        let documentID = submission.remoteID ?? submission.id.uuidString
        var updatedSubmission = submission
        updatedSubmission.remoteID = documentID
        updatedSubmission.deliveryStatus = .deliveredToBackend
        try await write(updatedSubmission, config: config, documentID: documentID)
        return SubmissionReceipt(deliveryStatus: .deliveredToBackend, remoteID: documentID)
    }

    static func deleteSubmission(_ submission: ModeratedEventSubmission) async throws {
        guard let config = FirebaseRuntimeConfig.load(),
              let documentID = submission.remoteID ?? Optional(submission.id.uuidString) else {
            return
        }

        var request = URLRequest(url: documentURL(config: config, documentID: documentID))
        request.httpMethod = "DELETE"

        let (_, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SubmissionWorkflowError.backendRejected
        }
    }

    static func isConfigured() -> Bool {
        FirebaseRuntimeConfig.load() != nil
    }

    private static func write(_ submission: ModeratedEventSubmission, config: FirebaseRuntimeConfig, documentID: String) async throws {
        let payload = try SubmissionPayloadCodec.string(from: submission)
        let requestBody = FirestoreWriteRequest(fields: [
            "payload": .string(payload),
            "status": .string(submission.status.rawValue),
            "createdAt": .integer(Int64(submission.createdAt.timeIntervalSince1970 * 1000)),
            "title": .string(submission.title),
            "venue": .string(submission.venue),
            "contactEmail": .string(submission.contactEmail),
            "eventDate": .integer(Int64(submission.submission.date.timeIntervalSince1970 * 1000)),
            "hasVendors": .boolean(submission.submission.hasVendors),
        ])

        var request = URLRequest(url: documentURL(config: config, documentID: documentID))
        request.httpMethod = "PATCH"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(requestBody)

        let (_, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SubmissionWorkflowError.backendRejected
        }
    }

    private static func collectionURL(config: FirebaseRuntimeConfig) -> URL {
        URL(string: "https://firestore.googleapis.com/v1/projects/\(config.projectID)/databases/(default)/documents/\(collectionName)?key=\(config.apiKey)")!
    }

    private static func documentURL(config: FirebaseRuntimeConfig, documentID: String) -> URL {
        URL(string: "https://firestore.googleapis.com/v1/projects/\(config.projectID)/databases/(default)/documents/\(collectionName)/\(documentID)?key=\(config.apiKey)")!
    }

    private static func documentID(from fullName: String) -> String {
        fullName.components(separatedBy: "/").last ?? fullName
    }
}

private enum GoogleCalendarParser {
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

    private static func makeEvent(from fields: [String: String]) -> Event? {
        let startKey = fields.keys.first(where: { $0.hasPrefix("DTSTART") })
        guard
            let summary = unescapedText(fields["SUMMARY"] ?? "").nilIfBlank,
            let startKey,
            let startDate = parseDate(value: fields[startKey] ?? "", key: startKey)
        else {
            return nil
        }

        let location = unescapedText(fields["LOCATION"] ?? "")
        let description = unescapedText(fields["DESCRIPTION"] ?? "")
        let url = fields["URL"]?.trimmingCharacters(in: .whitespacesAndNewlines)
            ?? firstURL(in: description)
            ?? AppLinks.googleCalendarEmbed.absoluteString

        let locationParts = location
            .split(separator: ",", omittingEmptySubsequences: true)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }

        let venue = locationParts.first ?? "Drive for Dana Event"
        let address = location.nilIfBlank ?? venue
        let city = locationParts.dropFirst().first ?? ""
        let state = locationParts.count > 2 ? locationParts[2] : "NY"
        let zip = locationParts.count > 3 ? locationParts[3] : ""
        let normalizedDescription = description.replacingOccurrences(of: "\\n", with: "\n")
        let eventType = inferEventType(summary: summary, description: normalizedDescription)
        let uid = fields["UID"] ?? "\(summary)-\(startDate.timeIntervalSince1970)"

        return Event(
            id: stableUUID(for: uid),
            type: eventType,
            title: summary,
            date: startDate,
            rainDate: nil,
            venue: venue,
            address: address,
            city: city,
            state: state,
            zip: zip,
            contactName: "Drive for Dana",
            contactEmail: "",
            contactPhone: "",
            websiteURL: url,
            entryFee: "",
            showCarFee: "",
            hasVendors: normalizedDescription.localizedCaseInsensitiveContains("vendor"),
            notes: normalizedDescription,
            weatherSummary: "",
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: nil
        )
    }

    private static func parseDate(value: String, key: String) -> Date? {
        let cleanedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)

        if key.contains("VALUE=DATE") {
            return allDayFormatter.date(from: cleanedValue)
        }

        if cleanedValue.hasSuffix("Z") {
            return utcFormatter.date(from: cleanedValue)
        }

        floatingFormatter.timeZone = timeZone(from: key) ?? TimeZone(identifier: "America/New_York")
        return floatingFormatter.date(from: cleanedValue)
    }

    private static func timeZone(from key: String) -> TimeZone? {
        guard
            let range = key.range(of: "TZID=")
        else {
            return nil
        }

        let tzid = key[range.upperBound...]
            .split(separator: ";", omittingEmptySubsequences: true)
            .first
            .map(String.init) ?? ""

        return TimeZone(identifier: tzid)
    }

    private static func inferEventType(summary: String, description: String) -> EventType {
        let searchableText = "\(summary) \(description)".lowercased()
        return searchableText.contains("cruise") ? .cruiseNight : .carShow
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
    value
        .replacingOccurrences(of: "\\n", with: "\n")
        .replacingOccurrences(of: "\\,", with: ",")
        .replacingOccurrences(of: "\\;", with: ";")
        .replacingOccurrences(of: "\\\\", with: "\\")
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
                } else if let resolved = try? await geocode(query: query) {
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
                let query = geocodingQuery(for: event)
                let resolved = try await geocode(query: query)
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

    private static func geocodingQuery(for event: Event) -> String {
        if !event.fullAddress.isEmpty {
            return event.fullAddress
        }

        let fallbackParts = [event.venue, event.city, event.state, event.zip]
            .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

        return fallbackParts.joined(separator: ", ")
    }

    private static func geocode(query: String) async throws -> (latitude: Double, longitude: Double) {
        var components = URLComponents(string: "https://geocoding.geo.census.gov/geocoder/locations/onelineaddress")!
        components.queryItems = [
            URLQueryItem(name: "address", value: query),
            URLQueryItem(name: "benchmark", value: "Public_AR_Current"),
            URLQueryItem(name: "format", value: "json")
        ]

        var request = URLRequest(url: components.url!)
        request.setValue("DriveForDana/1.0", forHTTPHeaderField: "User-Agent")

        let (data, _) = try await URLSession.shared.data(for: request)
        let response = try JSONDecoder().decode(CensusGeocodeResponse.self, from: data)

        guard let firstMatch = response.result.addressMatches.first else {
            throw WeatherLookupError.noGeocodeMatch
        }

        return (latitude: firstMatch.coordinates.y, longitude: firstMatch.coordinates.x)
    }

    private static func forecast(for event: Event, latitude: Double, longitude: Double) async throws -> EventDayWeather? {
        var pointsRequest = URLRequest(url: URL(string: "https://api.weather.gov/points/\(latitude),\(longitude)")!)
        pointsRequest.setValue("DriveForDana/1.0", forHTTPHeaderField: "User-Agent")

        let (pointsData, _) = try await URLSession.shared.data(for: pointsRequest)
        let pointsResponse = try JSONDecoder().decode(WeatherPointsResponse.self, from: pointsData)

        var forecastRequest = URLRequest(url: pointsResponse.properties.forecast)
        forecastRequest.setValue("DriveForDana/1.0", forHTTPHeaderField: "User-Agent")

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
    private static let moderationLiveSyncInterval: Duration = .seconds(15)

    @Published private(set) var events: [Event] = []
    @Published var favorites: Set<UUID> = []
    @Published var isLoading = false
    @Published var lastRefresh: Date?
    @Published var errorMessage: String?
    @Published private(set) var moderatedSubmissions: [ModeratedEventSubmission] = []

    @AppStorage("dfd.favoriteIDs") private var favoriteIDsData: Data = Data()
    @AppStorage("dfd.lastRefresh") private var lastRefreshInterval: Double = 0
    @AppStorage("dfd.reviewedSubmissions") private var moderatedSubmissionsData: Data = Data()
    @AppStorage("dfd.submittedEvents") private var legacySubmittedEventsData: Data = Data()
    @AppStorage("dfd.submissionAttemptHistory") private var submissionAttemptHistoryData: Data = Data()
    @AppStorage("dfd.googleCalendarEvents") private var googleCalendarEventsData: Data = Data()
    @AppStorage("dfd.googleCalendarCacheAt") private var googleCalendarCacheInterval: Double = 0
    @AppStorage("dfd.weatherCache") private var weatherCacheData: Data = Data()

    private var googleCalendarEvents: [Event] = []
    private var hasBootstrapped = false
    private var backgroundWarmupTask: Task<Void, Never>?
    private var moderationLiveSyncTask: Task<Void, Never>?
    private var weatherRefreshGeneration = 0
    private var isSyncingModeratedSubmissions = false

    func bootstrap() async {
        guard !hasBootstrapped else { return }
        hasBootstrapped = true

        loadFavorites()
        loadLastRefresh()
        loadCachedGoogleCalendarEvents()
        loadModeratedSubmissions()
        rebuildEvents()
        startModerationLiveSync()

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

        await syncModeratedSubmissions(reportErrors: reportErrors)
        await refreshWeatherForecasts()
    }

    private func warmLaunchData() async {
        if shouldUseCachedCalendarOnLaunch {
            await syncModeratedSubmissions(reportErrors: false)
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

    var pendingSubmissions: [ModeratedEventSubmission] {
        moderatedSubmissions.filter { $0.status == .pending }
            .sorted { $0.createdAt > $1.createdAt }
    }

    var actionableSubmissions: [ModeratedEventSubmission] {
        moderatedSubmissions
            .filter { $0.status == .pending || $0.status == .needsChanges }
            .sorted { lhs, rhs in
                let lhsDate = lhs.reviewedAt ?? lhs.createdAt
                let rhsDate = rhs.reviewedAt ?? rhs.createdAt
                return lhsDate > rhsDate
            }
    }

    var needsChangesSubmissionCount: Int {
        moderatedSubmissions.filter { $0.status == .needsChanges }.count
    }

    var approvedSubmissionCount: Int {
        moderatedSubmissions.filter { $0.status == .approved }.count
    }

    var rejectedSubmissionCount: Int {
        moderatedSubmissions.filter { $0.status == .rejected }.count
    }

    var recentReviewedSubmissions: [ModeratedEventSubmission] {
        moderatedSubmissions
            .filter { $0.status == .approved || $0.status == .rejected }
            .sorted { ($0.reviewedAt ?? .distantPast) > ($1.reviewedAt ?? .distantPast) }
            .prefix(3)
            .map { $0 }
    }

    func submitEvent(_ submission: EventSubmission) async throws {
        try validate(submission: submission)
        recordSubmissionAttempt()

        var pendingSubmission = ModeratedEventSubmission.pending(from: submission)
        let receipt = try await PendingSubmissionService.submit(pendingSubmission)
        pendingSubmission.deliveryStatus = receipt.deliveryStatus
        pendingSubmission.remoteID = receipt.remoteID

        moderatedSubmissions.insert(pendingSubmission, at: 0)
        saveModeratedSubmissions()
        rebuildEvents()
    }

    func updateSubmission(_ submissionID: UUID, with updatedSubmission: EventSubmission) async throws {
        guard let index = moderatedSubmissions.firstIndex(where: { $0.id == submissionID }) else { return }

        apply(updatedSubmission, to: index, resetApprovalState: moderatedSubmissions[index].status != .approved)
        let receipt = try await PendingSubmissionService.saveSubmission(moderatedSubmissions[index])
        moderatedSubmissions[index].deliveryStatus = receipt.deliveryStatus
        moderatedSubmissions[index].remoteID = receipt.remoteID
        saveModeratedSubmissions()
        rebuildEvents()
    }

    func resubmitSubmission(_ submissionID: UUID, with updatedSubmission: EventSubmission) async throws {
        guard let index = moderatedSubmissions.firstIndex(where: { $0.id == submissionID }) else { return }

        apply(updatedSubmission, to: index, resetApprovalState: true)
        moderatedSubmissions[index].status = .pending
        moderatedSubmissions[index].reviewedAt = nil
        moderatedSubmissions[index].reviewerName = ""
        moderatedSubmissions[index].reviewerNotes = ""
        moderatedSubmissions[index].approvedEvent = nil

        let receipt = try await PendingSubmissionService.saveSubmission(moderatedSubmissions[index])
        moderatedSubmissions[index].deliveryStatus = receipt.deliveryStatus
        moderatedSubmissions[index].remoteID = receipt.remoteID
        saveModeratedSubmissions()
        rebuildEvents()
    }

    func deleteSubmission(_ submissionID: UUID) async throws {
        guard let index = moderatedSubmissions.firstIndex(where: { $0.id == submissionID }) else { return }
        let removedSubmission = moderatedSubmissions.remove(at: index)
        saveModeratedSubmissions()
        rebuildEvents()

        do {
            try await PendingSubmissionService.deleteSubmission(removedSubmission)
        } catch {
            moderatedSubmissions.insert(removedSubmission, at: index)
            saveModeratedSubmissions()
            rebuildEvents()
            throw error
        }
    }

    func reviewSubmission(
        _ submissionID: UUID,
        action: SubmissionReviewAction,
        reviewerName: String,
        notes: String
    ) {
        guard let index = moderatedSubmissions.firstIndex(where: { $0.id == submissionID }) else { return }
        let trimmedReviewer = reviewerName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedNotes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        moderatedSubmissions[index].status = action.resultStatus
        moderatedSubmissions[index].reviewedAt = .now
        moderatedSubmissions[index].reviewerName = trimmedReviewer
        moderatedSubmissions[index].reviewerNotes = trimmedNotes
        moderatedSubmissions[index].reviewHistory.append(
            SubmissionReviewEntry(
                action: action,
                reviewerName: trimmedReviewer.isEmpty ? "Team Review" : trimmedReviewer,
                notes: trimmedNotes
            )
        )

        if action == .approve {
            moderatedSubmissions[index].emailVerificationStatus = .verified
            moderatedSubmissions[index].approvedEvent = moderatedSubmissions[index].submission.asEvent(id: moderatedSubmissions[index].id)
            moderatedSubmissions[index].approvedEvent?.photoURLs = moderatedSubmissions[index].attachedPhotoURLs.isEmpty ? nil : moderatedSubmissions[index].attachedPhotoURLs
        } else {
            moderatedSubmissions[index].approvedEvent = nil
        }

        saveModeratedSubmissions()
        rebuildEvents()

        Task {
            try? await PendingSubmissionService.saveReview(moderatedSubmissions[index])
            if action == .approve {
                await refreshWeatherForecasts()
            }
        }
    }

    private func startModerationLiveSync() {
        guard PendingSubmissionService.isConfigured() else { return }

        moderationLiveSyncTask?.cancel()
        moderationLiveSyncTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: Self.moderationLiveSyncInterval)
                guard !Task.isCancelled, let self else { break }
                let didChange = await self.syncModeratedSubmissions(reportErrors: false)
                if didChange {
                    await self.refreshWeatherForecasts()
                }
            }
        }
    }

    private func apply(_ updatedSubmission: EventSubmission, to index: Int, resetApprovalState: Bool) {
        moderatedSubmissions[index].submission = updatedSubmission
        moderatedSubmissions[index].moderationNotes = updatedSubmission.editRequestNotes.trimmingCharacters(in: .whitespacesAndNewlines)
        moderatedSubmissions[index].attachedPhotoURLs = updatedSubmission.attachedPhotoURLs

        if resetApprovalState {
            moderatedSubmissions[index].approvedEvent = nil
            return
        }

        var approvedEvent = updatedSubmission.asEvent(id: moderatedSubmissions[index].id)
        approvedEvent.photoURLs = updatedSubmission.attachedPhotoURLs.isEmpty ? nil : updatedSubmission.attachedPhotoURLs
        moderatedSubmissions[index].approvedEvent = approvedEvent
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
        let baseEvents = googleCalendarEvents.isEmpty ? SampleData.events : googleCalendarEvents
        let approvedEvents = moderatedSubmissions.compactMap { submission in
            submission.status == .approved ? submission.approvedEvent : nil
        }

        events = (baseEvents + approvedEvents)
            .sorted { $0.date < $1.date }
    }

    private var shouldUseCachedCalendarOnLaunch: Bool {
        guard googleCalendarCacheInterval > 0 else { return false }
        return Date.now.timeIntervalSince1970 - googleCalendarCacheInterval < Self.launchRefreshInterval
    }

    private func refreshWeatherForecasts() async {
        let baseEventsSnapshot = googleCalendarEvents.isEmpty ? SampleData.events : googleCalendarEvents
        let approvedEventsSnapshot = moderatedSubmissions.compactMap { submission in
            submission.status == .approved ? submission.approvedEvent : nil
        }
        let weatherCacheSnapshot = weatherCache
        let cachedBaseEvents = baseEventsSnapshot.map { applyCachedWeather(to: $0, using: weatherCacheSnapshot) }
        let cachedApprovedEvents = approvedEventsSnapshot.map { applyCachedWeather(to: $0, using: weatherCacheSnapshot) }
        weatherRefreshGeneration += 1
        let refreshGeneration = weatherRefreshGeneration

        // Run all the heavy network work off the main actor so the UI never freezes
        let (enrichedBaseEvents, enrichedApprovedEvents) = await Task.detached(priority: .utility) {
            async let base = EventDayWeatherService.enrich(events: cachedBaseEvents)
            async let approved = EventDayWeatherService.enrich(events: cachedApprovedEvents)
            return await (base, approved)
        }.value

        guard refreshGeneration == weatherRefreshGeneration else { return }

        // Back on MainActor: apply results
        let enrichedApprovedByID = Dictionary(uniqueKeysWithValues: enrichedApprovedEvents.map { ($0.id, $0) })

        if !googleCalendarEvents.isEmpty {
            googleCalendarEvents = enrichedBaseEvents
        }

        for index in moderatedSubmissions.indices {
            guard moderatedSubmissions[index].status == .approved,
                  let approvedEvent = moderatedSubmissions[index].approvedEvent,
                  let enriched = enrichedApprovedByID[approvedEvent.id] else { continue }
            moderatedSubmissions[index].approvedEvent = enriched
        }
        saveModeratedSubmissions()
        updateWeatherCache(with: enrichedBaseEvents + enrichedApprovedEvents)

        events = (enrichedBaseEvents + enrichedApprovedEvents)
            .sorted { $0.date < $1.date }
    }

    private func saveCachedGoogleCalendarEvents() {
        googleCalendarEventsData = (try? JSONEncoder().encode(googleCalendarEvents)) ?? Data()
        googleCalendarCacheInterval = Date.now.timeIntervalSince1970
    }

    private func saveModeratedSubmissions() {
        moderatedSubmissionsData = (try? JSONEncoder().encode(moderatedSubmissions)) ?? Data()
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

    private func loadModeratedSubmissions() {
        if let decoded = try? JSONDecoder().decode([ModeratedEventSubmission].self, from: moderatedSubmissionsData) {
            moderatedSubmissions = decoded
            return
        }

        guard let decoded = try? JSONDecoder().decode([Event].self, from: legacySubmittedEventsData) else { return }
        moderatedSubmissions = decoded.map(ModeratedEventSubmission.approved(from:))
        saveModeratedSubmissions()
        legacySubmittedEventsData = Data()
    }

    @discardableResult
    private func syncModeratedSubmissions(reportErrors: Bool = false) async -> Bool {
        guard PendingSubmissionService.isConfigured(), !isSyncingModeratedSubmissions else { return false }

        isSyncingModeratedSubmissions = true
        defer { isSyncingModeratedSubmissions = false }

        do {
            let remoteSubmissions = try await PendingSubmissionService.fetchAll()
            guard remoteSubmissions != moderatedSubmissions else { return false }
            moderatedSubmissions = remoteSubmissions
            saveModeratedSubmissions()
            rebuildEvents()
            return true
        } catch {
            if reportErrors {
                errorMessage = "Unable to sync Firebase submissions right now."
            }
            return false
        }
    }

    private func validate(submission: EventSubmission) throws {
        let trimmedEmail = submission.contactEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmedEmail.contains("@"), trimmedEmail.contains(".") else {
            throw SubmissionWorkflowError.invalidEmail
        }
        guard submission.honeypot.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw SubmissionWorkflowError.spamDetected
        }
        let history = submissionAttemptHistory
        let now = Date.now
        let lastMinuteAttempts = history.filter { now.timeIntervalSince($0) < 60 }
        let lastHourAttempts = history.filter { now.timeIntervalSince($0) < 3600 }
        guard lastMinuteAttempts.isEmpty, lastHourAttempts.count < 5 else {
            throw SubmissionWorkflowError.tooManyRecentSubmissions
        }
    }

    private func recordSubmissionAttempt() {
        let now = Date.now
        submissionAttemptHistory = (submissionAttemptHistory + [now])
            .filter { now.timeIntervalSince($0) < 3600 }
    }

    private var submissionAttemptHistory: [Date] {
        get {
            guard let timestamps = try? JSONDecoder().decode([Double].self, from: submissionAttemptHistoryData) else {
                return []
            }
            return timestamps.map(Date.init(timeIntervalSince1970:))
        }
        set {
            let timestamps = newValue.map(\.timeIntervalSince1970)
            submissionAttemptHistoryData = (try? JSONEncoder().encode(timestamps)) ?? Data()
        }
    }
}

struct RootTabView: View {
    @EnvironmentObject private var store: EventStore
    @State private var selectedTab: AppTab = .events

    var body: some View {
        TabView(selection: $selectedTab) {
            EventsHomeView()
                .tag(AppTab.events)
                .tabItem {
                    Label("Events", systemImage: "car.2.fill")
                }

            FavoritesView()
                .tag(AppTab.favorites)
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }

            SubmitEventView()
                .tag(AppTab.submit)
                .tabItem {
                    Label("Submit", systemImage: "square.and.pencil")
                }

            SettingsAboutView()
                .tag(AppTab.settings)
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .badge(store.actionableSubmissions.isEmpty ? 0 : store.actionableSubmissions.count)
        }
        .tabViewStyle(.automatic)
        .symbolRenderingMode(.hierarchical)
        .background(Color.clear)
        .toolbarBackground(AppTheme.warmPaper.opacity(0.96), for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .toolbarColorScheme(.light, for: .tabBar)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(.spring(response: 0.32, dampingFraction: 0.88), value: selectedTab)
        .onAppear {
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(AppTheme.warmPaper)
            appearance.shadowColor = UIColor(AppTheme.brandRedBorder.opacity(0.45))
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
        .environment(\.defaultMinListRowHeight, 54)
        .overlay(alignment: .bottom) {
            LinearGradient(
                colors: [Color.clear, AppTheme.brandRed.opacity(0.08)],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 12)
            .allowsHitTesting(false)
        }
        .environment(\.defaultMinListHeaderHeight, 28)
    }
}

private enum AppTab: Hashable {
    case events
    case favorites
    case submit
    case settings
}

struct EventsHomeView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var selectedType: EventType = .carShow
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
            .filter { !vendorsOnly || $0.hasVendors }
            .filter {
                searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                $0.searchBlob.contains(searchText.lowercased())
            }
            .sorted { $0.date < $1.date }
    }

    var body: some View {
        let filteredEvents = filteredEvents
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
                                .padding(.top, 12)

                            if filteredEvents.isEmpty {
                                ContentUnavailableView(
                                    "No events found",
                                    systemImage: "calendar.badge.exclamationmark",
                                    description: Text("Try changing the event type, turning off vendor-only filtering, or clearing your search.")
                                )
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, horizontalPadding + 8)
                                .padding(.top, 12)
                            } else {
                                ForEach(filteredEvents) { event in
                                    NavigationLink(value: event) {
                                        EventRow(event: event, isFavorite: store.isFavorite(event))
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityHint("Opens event details")
                                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                        Button {
                                            store.toggleFavorite(event)
                                        } label: {
                                            Label(store.isFavorite(event) ? "Unsave" : "Save",
                                                  systemImage: store.isFavorite(event) ? "heart.slash" : "heart")
                                        }
                                        .tint(store.isFavorite(event) ? AppTheme.brandRedDark : AppTheme.brandRed)
                                    }
                                }

                                AdMobBannerSection(availableWidth: max(proxy.size.width - (horizontalPadding * 2), 320))
                                    .padding(.horizontal, horizontalPadding)
                                    .padding(.top, 6)
                            }
                        }
                        .padding(.bottom, proxy.safeAreaInsets.bottom + 88)
                    }
                    .contentMargins(.top, 0, for: .scrollContent)
                    .background(Color.clear)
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
    }

    private func headerBlock(matchingEventsCount: Int, nextEventDateText: String, isCompactLayout: Bool, availableWidth: CGFloat) -> some View {
        let contentPadding = LayoutGuide.cardPadding(for: availableWidth, dynamicTypeSize: dynamicTypeSize)
        let heroSpacing = LayoutGuide.heroSpacing(for: availableWidth, dynamicTypeSize: dynamicTypeSize)

        return VStack(alignment: .leading, spacing: heroSpacing) {
            VStack(alignment: .leading, spacing: 12) {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 10) {
                        foundationLabel
                        liveScheduleLabel
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        foundationLabel
                        liveScheduleLabel
                    }
                }

                Text("Drive for Dana")
                    .font(isCompactLayout ? .title.bold() : .largeTitle.bold())
                    .foregroundStyle(AppTheme.ink)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Find the next fundraiser, cruise night, or community event supporting the foundation.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                headerSearchField
            }

            BrandBannerView()
                .shadow(color: AppTheme.brandRed.opacity(0.12), radius: 18, y: 10)

            VStack(alignment: .leading, spacing: 8) {
                Text("Cruise nights, car shows, and community support")
                    .font(.title2.bold())
                    .foregroundStyle(AppTheme.ink)
                    .accessibilityAddTraits(.isHeader)

                Text("Stay on top of upcoming events, save favorites, and support the mission behind every gathering.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: isCompactLayout ? 140 : 150), spacing: 12)],
                alignment: .leading,
                spacing: 12
            ) {
                MetricTile(title: "Showing", value: "\(matchingEventsCount)", subtitle: selectedType.rawValue, systemImage: "calendar.badge.clock")
                MetricTile(title: "Saved", value: "\(savedCount)", subtitle: "Favorites", systemImage: "heart.fill")
                MetricTile(title: "Next up", value: nextEventDateText, subtitle: "On deck", systemImage: "flag.checkered.2.crossed")
            }
            .contentTransition(.numericText())

            if let lastRefresh = store.lastRefresh {
                Label("Updated \(lastRefresh.formatted(date: .abbreviated, time: .shortened))", systemImage: "clock.arrow.circlepath")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(AppTheme.brandRedDark)
            }

            Picker("Event Type", selection: $selectedType) {
                ForEach(EventType.allCases) { type in
                    Label(type.rawValue, systemImage: type.symbol).tag(type)
                }
            }
            .pickerStyle(.segmented)
            .accessibilityLabel("Event type")

            Toggle(isOn: $vendorsOnly) {
                Label("Show only events with vendors", systemImage: "storefront")
            }
            .toggleStyle(.switch)

            if vendorsOnly || !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        filterPills
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        filterPills
                    }
                }
            }

            Label("Every event helps fuel the foundation's work for Long Island children in need.", systemImage: "heart.circle")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(AppTheme.brandRedDark)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(AppTheme.calloutSurface)
                )
        }
        .padding(contentPadding)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(AppTheme.heroGradient(for: colorScheme))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 24, y: 10)
    }

    private var foundationLabel: some View {
        Label("Drive for Dana Foundation", systemImage: "heart.circle.fill")
            .font(.caption.weight(.bold))
            .foregroundStyle(AppTheme.brandRedDark)
    }

    private var liveScheduleLabel: some View {
        Text("Live schedule")
            .font(.caption.weight(.bold))
            .foregroundStyle(AppTheme.brandRedDark)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Capsule().fill(AppTheme.elevatedSurfaceSoft))
    }

    @ViewBuilder
    private var filterPills: some View {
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
                .foregroundStyle(.secondary)

            TextField("Search by show, venue, town, or contact", text: $searchText)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
                .onSubmit {
                    UIApplication.shared.dismissKeyboard()
                }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppTheme.brandRedBorder.opacity(0.7), lineWidth: 1)
        )
    }
}

struct AdMobBannerSection: View {
    let availableWidth: CGFloat

    private var bannerWidth: CGFloat {
        min(max(availableWidth, 320), 728)
    }

    private var adSize: AdSize {
        currentOrientationAnchoredAdaptiveBanner(width: bannerWidth)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Sponsored")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            BannerAdContainer(adSize: adSize)
                .frame(width: adSize.size.width, height: adSize.size.height)
                .frame(maxWidth: .infinity)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.brandRedBorder.opacity(0.8), lineWidth: 1)
        )
        .accessibilityElement(children: .contain)
    }
}

struct BannerAdContainer: UIViewRepresentable {
    let adSize: AdSize

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: adSize)
        banner.adUnitID = AdMobConfig.bannerAdUnitID
        banner.delegate = context.coordinator
        banner.load(Request())
        return banner
    }

    func updateUIView(_ uiView: BannerView, context: Context) {
        guard uiView.adSize.size != adSize.size else { return }
        uiView.adSize = adSize
        uiView.load(Request())
    }

    final class Coordinator: NSObject, BannerViewDelegate {
        func bannerViewDidReceiveAd(_ bannerView: BannerView) {}

        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: any Error) {
            #if DEBUG
            print("AdMob banner failed to load: \(error.localizedDescription)")
            #endif
        }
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
                                    message: "Keep the events you care about close at hand so you're ready when the next Drive for Dana weekend comes together.",
                                    systemImage: "heart.fill"
                                )

                                MetricTile(title: "Saved Events", value: "\(sortedFavorites.count)", subtitle: "Ready to revisit", systemImage: "heart.fill")
                            }
                            .listRowInsets(EdgeInsets(top: proxy.safeAreaInsets.top + 8, leading: 16, bottom: 12, trailing: 16))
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
                                ForEach(sortedFavorites) { event in
                                    NavigationLink(value: event) {
                                        EventRow(event: event, isFavorite: true)
                                    }
                                    .buttonStyle(.plain)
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
                    .toolbarBackground(AppTheme.warmPaper, for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct EventDetailView: View {
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var detailAlertMessage = ""
    @State private var isShowingDetailAlert = false
    let event: Event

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
                        }
                        detailHeader(isCompactLayout: isCompactLayout, cardPadding: cardPadding)
                        actionButtons(isCompactLayout: isCompactLayout, availableWidth: proxy.size.width)
                        infoCards
                    }
                    .padding(.horizontal, horizontalPadding)
                    .padding(.top, max(12, proxy.safeAreaInsets.top * 0.15))
                    .padding(.bottom, proxy.safeAreaInsets.bottom + 88)
                }
                .scrollDismissesKeyboard(.immediately)
            }
            .navigationTitle("Event Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppTheme.warmPaper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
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
                        .tint(store.isFavorite(event) ? AppTheme.brandRedDark : AppTheme.brandRed)
                        .controlSize(.regular)
                        .accessibilityHint(store.isFavorite(event) ? "Removes this event from favorites" : "Adds this event to favorites")
                    }
                } else {
                    HStack(alignment: .top) {
                        Label(event.type.rawValue, systemImage: event.type.symbol)
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(AppTheme.brandRedSoft))

                        Spacer()

                        Button {
                            store.toggleFavorite(event)
                        } label: {
                            Label(
                                store.isFavorite(event) ? "Saved" : "Save",
                                systemImage: store.isFavorite(event) ? "heart.fill" : "heart"
                            )
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(store.isFavorite(event) ? AppTheme.brandRedDark : AppTheme.brandRed)
                        .controlSize(.regular)
                        .accessibilityHint(store.isFavorite(event) ? "Removes this event from favorites" : "Adds this event to favorites")
                    }
                }
            }

            Text(event.title)
                .font(.title.weight(.bold))
                .accessibilityAddTraits(.isHeader)

            VStack(alignment: .leading, spacing: 8) {
                Label(event.date.formatted(date: .complete, time: .shortened), systemImage: "calendar")
                if let rainDate = event.rainDate {
                    Label("Rain date: \(rainDate.formatted(date: .abbreviated, time: .shortened))", systemImage: "cloud.rain")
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
                ActionTile(title: "Email", systemImage: "envelope.fill") {
                    openURLString("mailto:\(event.contactEmail)")
                }
                ActionTile(title: "Call", systemImage: "phone.fill") {
                    openURLString("tel:\(event.contactPhone)")
                }
                ShareLink(item: shareText) {
                    Label("Share", systemImage: "square.and.arrow.up")
                        .frame(maxWidth: .infinity, minHeight: 72)
                        .multilineTextAlignment(.center)
                }
                .buttonStyle(.plain)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(AppTheme.brandRedDark)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(AppTheme.actionSurfaceStrong)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(AppTheme.brandRedBorder, lineWidth: 1)
                )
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
                detailRow("Phone", value: event.contactPhone, showDivider: false)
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
            "\(event.type.rawValue) on \(event.date.formatted(date: .complete, time: .shortened))",
            event.venue
        ]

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
    @EnvironmentObject private var store: EventStore
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var submission = EventSubmission()
    @State private var didSubmit = false
    @State private var isSubmitting = false
    @State private var submissionAlertTitle = "Submission Sent"
    @State private var submissionAlertMessage = ""

    var body: some View {
        GeometryReader { proxy in
            let isCompactLayout = LayoutGuide.isCompact(width: proxy.size.width, dynamicTypeSize: dynamicTypeSize)
            let horizontalPadding = LayoutGuide.horizontalPadding(for: proxy.size.width)

            NavigationStack {
                ZStack {
                    AppTheme.pageGradient(for: colorScheme)
                        .ignoresSafeArea()

                    Form {
                        Section {
                            ScreenIntroCard(
                                eyebrow: "Community Submission",
                                title: "Share the next fundraiser",
                                message: "Send event details into the review queue so coordinators can approve them before they appear in the public feed.",
                                systemImage: "square.and.pencil"
                            )
                            .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                            .listRowBackground(Color.clear)
                        }

                        Section("Event") {
                            TextField("Title", text: $submission.title)
                            Picker("Type", selection: $submission.type) {
                                ForEach(EventType.allCases) { type in
                                    Text(type.rawValue).tag(type)
                                }
                            }
                            DatePicker("Date", selection: $submission.date)
                            Toggle("Add a rain date", isOn: $submission.hasRainDate)
                            if submission.hasRainDate {
                                DatePicker("Rain Date", selection: $submission.rainDate)
                            }
                            Toggle("Vendors will be present", isOn: $submission.hasVendors)
                        }

                        Section("Location") {
                            TextField("Venue", text: $submission.venue)
                            TextField("Address", text: $submission.address)
                            TextField("City", text: $submission.city)
                            TextField("State", text: $submission.state)
                            TextField("ZIP", text: $submission.zip)
                        }

                        Section("Contact") {
                            TextField("Contact Name", text: $submission.contactName)
                            TextField("Contact Email", text: $submission.contactEmail)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                            TextField("Contact Phone", text: $submission.contactPhone)
                                .keyboardType(.phonePad)
                            TextField("Website", text: $submission.websiteURL)
                                .keyboardType(.URL)
                                .textInputAutocapitalization(.never)
                        }

                        Section("Fees and Notes") {
                            TextField("Entry Fee", text: $submission.entryFee)
                            TextField("Show Car Fee", text: $submission.showCarFee)
                            TextField("Weather outlook", text: $submission.weatherSummary)
                            TextField("Notes", text: $submission.notes, axis: .vertical)
                                .lineLimit(4...8)
                        }

                        Section("Photos and Review") {
                            TextField("Photo URLs (comma or newline separated)", text: $submission.photoURLsText, axis: .vertical)
                                .lineLimit(3...6)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                            TextField("Requested edits or review notes", text: $submission.editRequestNotes, axis: .vertical)
                                .lineLimit(2...5)
                        }

                        Section("Approval Flow") {
                            LabeledContent("Pending review") {
                                Text("\(store.pendingSubmissions.count)")
                            }
                            Text("Submissions now stay pending until they are approved. Only approved events appear in the public Events and Favorites tabs.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.top, proxy.safeAreaInsets.top + 2)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + (isCompactLayout ? 132 : 120))
                }
                .navigationTitle("Submit")
                .toolbarBackground(AppTheme.warmPaper, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .safeAreaInset(edge: .bottom) {
                    VStack(spacing: 8) {
                        Button {
                            Task {
                                await submit()
                            }
                        } label: {
                            ViewThatFits(in: .horizontal) {
                                submitActionContent(vertical: false)
                                submitActionContent(vertical: true)
                            }
                            .foregroundStyle(isFormValid ? Color.white : AppTheme.ink)
                            .padding(.horizontal, isCompactLayout ? 14 : 16)
                            .padding(.vertical, isCompactLayout ? 12 : 14)
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isFormValid ? AppTheme.brandRed : AppTheme.elevatedSurfaceSoft)
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(!isFormValid || isSubmitting)

                        if !isCompactLayout {
                            Text("Submissions are reviewed before they appear publicly.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.horizontal, horizontalPadding)
                    .padding(.top, 10)
                    .padding(.bottom, max(proxy.safeAreaInsets.bottom, 12))
                    .background(.ultraThinMaterial)
                }
                .alert(submissionAlertTitle, isPresented: $didSubmit) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text(submissionAlertMessage)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    @ViewBuilder
    private func submitActionContent(vertical: Bool) -> some View {
        if vertical {
            VStack(alignment: .leading, spacing: 10) {
                submitActionText

                if isSubmitting {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    Label("Submit Event", systemImage: "paperplane.fill")
                        .labelStyle(.titleAndIcon)
                }
            }
        } else {
            HStack {
                submitActionText

                Spacer(minLength: 12)

                if isSubmitting {
                    ProgressView()
                } else {
                    Label("Submit Event", systemImage: "paperplane.fill")
                        .labelStyle(.titleAndIcon)
                }
            }
        }
    }

    private var submitActionText: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(isFormValid ? "Ready to submit" : "Complete required details")
                .font(.subheadline.weight(.semibold))
                .fixedSize(horizontal: false, vertical: true)
            Text("Title, venue, and contact email are required.")
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var isFormValid: Bool {
        !submission.title.isEmpty && !submission.venue.isEmpty && !submission.contactEmail.isEmpty
    }

    @MainActor
    private func submit() async {
        isSubmitting = true
        defer { isSubmitting = false }

        do {
            try await store.submitEvent(submission)
            submissionAlertTitle = "Submission Sent"
            submissionAlertMessage = "Your event is now pending review. It will only appear in the public event feed after approval."
            didSubmit = true
            submission = EventSubmission()
        } catch {
            submissionAlertTitle = "Submission Problem"
            submissionAlertMessage = error.localizedDescription
            didSubmit = true
        }
    }
}

struct SettingsAboutView: View {
    @EnvironmentObject private var store: EventStore
    @EnvironmentObject private var adminAccess: AdminAccessController
    @AppStorage("dfd.appearanceMode") private var appearanceModeRaw = AppearanceMode.system.rawValue
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityDifferentiateWithoutColor) private var noColorOnly
    @Environment(\.openURL) private var openURL
    @StateObject private var permissionsStore = DevicePermissionsStore()

    private var appearanceMode: AppearanceMode {
        get { AppearanceMode(rawValue: appearanceModeRaw) ?? .system }
        nonmutating set { appearanceModeRaw = newValue.rawValue }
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
                                    title: "Settings and access",
                                    message: "Manage appearance, device access, review workflow, and support links from one place.",
                                    systemImage: "gearshape.fill"
                                )

                                LazyVGrid(columns: [GridItem(.adaptive(minimum: isCompactLayout ? 104 : 120), spacing: 12)], spacing: 12) {
                                    MetricTile(title: "Favorites", value: "\(store.favorites.count)", subtitle: "Saved", systemImage: "heart.fill")
                                    MetricTile(title: "Events", value: "\(store.events.count)", subtitle: "Loaded", systemImage: "calendar")
                                    MetricTile(title: "Queue", value: "\(store.actionableSubmissions.count)", subtitle: "Open tasks", systemImage: "checklist")
                                }
                            }
                            .listRowInsets(EdgeInsets(top: proxy.safeAreaInsets.top + 8, leading: 16, bottom: 8, trailing: 16))
                            .listRowBackground(Color.clear)
                        }

                        Section("Preferences") {
                            Picker("Color Mode", selection: Binding(
                                get: { appearanceMode },
                                set: { appearanceMode = $0 }
                            )) {
                                ForEach(AppearanceMode.allCases) { mode in
                                    Text(mode.title).tag(mode)
                                }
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
                        }

                        Section("Accessibility") {
                            LabeledContent("Dynamic Type") {
                                Text(dynamicTypeSize.isAccessibilitySize ? "Accessibility Size" : "Standard")
                            }
                            LabeledContent("Reduce Motion") {
                                Text(reduceMotion ? "On" : "Off")
                            }
                            LabeledContent("Differentiate Without Color") {
                                Text(noColorOnly ? "On" : "Off")
                            }
                        }

                        Section("App Snapshot") {
                            LabeledContent("Saved favorites") {
                                Text("\(store.favorites.count)")
                            }
                            LabeledContent("Loaded events") {
                                Text("\(store.events.count)")
                            }
                            LabeledContent("Pending submissions") {
                                Text("\(store.pendingSubmissions.count)")
                            }
                        }

                        Section("Event Coordinator") {
                            NavigationLink {
                                CoordinatorAccessView()
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Coordinator Access")
                                        .font(.headline)
                                        .foregroundStyle(AppTheme.ink)

                                    Text(adminAccess.canAccessCoordinator
                                         ? "Coordinator tools are unlocked and ready."
                                         : "Sign in with an approved Firebase admin account and unlock with the app passcode.")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                                .padding(.vertical, 2)
                            }

                            LabeledContent("Open tasks") {
                                Text("\(store.actionableSubmissions.count)")
                            }
                            LabeledContent("Admin account") {
                                Text(adminAccess.isSignedIn ? "Signed In" : "Signed Out")
                            }
                            LabeledContent("Passcode lock") {
                                Text(adminAccess.hasPasscode ? (adminAccess.isCoordinatorUnlocked ? "Unlocked" : "Locked") : "Not Set")
                            }
                        }

                        Section("Support Drive for Dana") {
                            Button {
                                openURL(AppLinks.website)
                            } label: {
                                Label("Visit Official Website", systemImage: "safari")
                            }

                            Button {
                                openURL(AppLinks.facebook)
                            } label: {
                                Label("Open Facebook Page", systemImage: "facebook")
                            }

                            Button {
                                openURL(AppLinks.instagram)
                            } label: {
                                Label("Open Instagram Page", systemImage: "camera")
                            }

                            Button {
                                openURL(AppLinks.donate)
                            } label: {
                                Label("Donate Now", systemImage: "heart.circle.fill")
                            }
                            .tint(AppTheme.brandRed)
                        }

                        Section("Review Snapshot") {
                            LabeledContent("Pending") {
                                Text("\(store.pendingSubmissions.count)")
                            }
                            LabeledContent("Needs Changes") {
                                Text("\(store.needsChangesSubmissionCount)")
                            }
                            LabeledContent("Approved") {
                                Text("\(store.approvedSubmissionCount)")
                            }
                            LabeledContent("Rejected") {
                                Text("\(store.rejectedSubmissionCount)")
                            }

                            Text("Open the coordinator queue to review, edit, delete, or resubmit submitted events before they appear publicly.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }

                        Section("App Info") {
                            Text("Visit drivefordana.org to learn more about the foundation, upcoming events, and ways to help Long Island children in need.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.immediately)
                    .safeAreaPadding(.bottom, proxy.safeAreaInsets.bottom + 82)
                }
                .navigationTitle("Settings")
                .toolbarBackground(AppTheme.warmPaper, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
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
}

struct DevicePermissionsView: View {
    @EnvironmentObject private var permissionsStore: DevicePermissionsStore
    @Environment(\.openURL) private var openURL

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

struct CoordinatorAccessView: View {
    @EnvironmentObject private var adminAccess: AdminAccessController
    @State private var email = ""
    @State private var password = ""
    @State private var newPasscode = ""
    @State private var confirmPasscode = ""
    @State private var unlockPasscode = ""
    @State private var accessAlertTitle = ""
    @State private var accessAlertMessage = ""
    @State private var showsAccessAlert = false

    var body: some View {
        List {
            Section("Admin Sign-In") {
                if let email = adminAccess.signedInEmail {
                    LabeledContent("Signed in as") {
                        Text(email)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }

                    Button("Sign Out", role: .destructive) {
                        adminAccess.signOut()
                    }
                } else {
                    TextField("Admin email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    SecureField("Password", text: $password)

                    Button {
                        Task {
                            await signIn()
                        }
                    } label: {
                        if adminAccess.isSigningIn {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Sign In with Firebase")
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(AppTheme.brandRed)
                    .disabled(email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || password.isEmpty || adminAccess.isSigningIn)

                    Text("Only approved admin accounts can open the coordinator tools.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Section("App Passcode") {
                if adminAccess.hasPasscode {
                    LabeledContent("Status") {
                        Text(adminAccess.isCoordinatorUnlocked ? "Unlocked" : "Locked")
                    }

                    if adminAccess.isCoordinatorUnlocked {
                        Button("Lock Coordinator") {
                            adminAccess.lock()
                        }
                    } else {
                        SecureField("Enter passcode", text: $unlockPasscode)
                            .keyboardType(.numberPad)

                        Button("Unlock") {
                            unlock()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(AppTheme.brandRed)
                        .disabled(unlockPasscode.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }

                    Text("The coordinator queue locks again when the app leaves the foreground.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } else {
                    SecureField("New passcode", text: $newPasscode)
                        .keyboardType(.numberPad)
                    SecureField("Confirm passcode", text: $confirmPasscode)
                        .keyboardType(.numberPad)

                    Button("Set Passcode") {
                        setPasscode()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(AppTheme.brandRed)
                    .disabled(newPasscode.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || confirmPasscode.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }

            Section("Coordinator Queue") {
                if adminAccess.canAccessCoordinator {
                    NavigationLink {
                        EventCoordinatorView()
                    } label: {
                        Label("Open Coordinator Queue", systemImage: "checklist")
                    }
                } else {
                    Text("Sign in with an approved admin account and unlock the local passcode to open the review queue.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Coordinator Access")
        .alert(accessAlertTitle, isPresented: $showsAccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(accessAlertMessage)
        }
    }

    @MainActor
    private func signIn() async {
        do {
            try await adminAccess.signIn(email: email, password: password)
            password = ""
        } catch {
            accessAlertTitle = "Sign-In Problem"
            accessAlertMessage = error.localizedDescription
            showsAccessAlert = true
        }
    }

    private func setPasscode() {
        do {
            try adminAccess.setPasscode(newPasscode, confirmation: confirmPasscode)
            newPasscode = ""
            confirmPasscode = ""
        } catch {
            accessAlertTitle = "Passcode Problem"
            accessAlertMessage = error.localizedDescription
            showsAccessAlert = true
        }
    }

    private func unlock() {
        do {
            try adminAccess.unlock(with: unlockPasscode)
            unlockPasscode = ""
        } catch {
            accessAlertTitle = "Unlock Problem"
            accessAlertMessage = error.localizedDescription
            showsAccessAlert = true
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

struct EventCoordinatorView: View {
    @EnvironmentObject private var adminAccess: AdminAccessController
    @EnvironmentObject private var store: EventStore
    @State private var selectedSubmissionForReview: ModeratedEventSubmission?
    @State private var selectedSubmissionForEditing: ModeratedEventSubmission?
    @State private var coordinatorAlertMessage = ""
    @State private var showsCoordinatorAlert = false

    var body: some View {
        Group {
            if adminAccess.canAccessCoordinator {
                List {
                    Section("Coordinator Overview") {
                        ScreenIntroCard(
                            eyebrow: "Review Queue",
                            title: "Coordinator dashboard",
                            message: "Keep the approval flow moving by reviewing pending events, requesting edits, and publishing only the submissions that are ready.",
                            systemImage: "checkmark.circle.badge.questionmark"
                        )
                        .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 12, trailing: 0))
                        .listRowBackground(Color.clear)

                        LabeledContent("Needs review") {
                            Text("\(store.pendingSubmissions.count)")
                        }
                        LabeledContent("Needs edits") {
                            Text("\(store.needsChangesSubmissionCount)")
                        }
                        LabeledContent("Open tasks") {
                            Text("\(store.actionableSubmissions.count)")
                        }

                        Text("This queue keeps event review work simple: open a submission, make edits, delete invalid items, or send corrected details back into review.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Section("Open Task List") {
                        if store.actionableSubmissions.isEmpty {
                            Text("There are no submitted events waiting on the coordinator right now.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(store.actionableSubmissions) { submission in
                                CoordinatorSubmissionRow(
                                    submission: submission,
                                    onReview: {
                                        selectedSubmissionForReview = submission
                                    },
                                    onEdit: {
                                        selectedSubmissionForEditing = submission
                                    },
                                    onDelete: {
                                        await performDelete(for: submission)
                                    },
                                    onSubmit: {
                                        await performResubmit(for: submission, with: submission.submission)
                                    }
                                )
                            }
                        }
                    }
        
                    if !store.recentReviewedSubmissions.isEmpty {
                        Section("Recently Reviewed") {
                            ForEach(store.recentReviewedSubmissions) { reviewed in
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        Text(reviewed.title.isEmpty ? "Untitled submission" : reviewed.title)
                                            .font(.subheadline.weight(.semibold))
                                            .foregroundStyle(AppTheme.ink)

                                        Spacer(minLength: 8)

                                        SubmissionStatusBadge(status: reviewed.status)
                                    }

                                    Text(reviewed.venue.isEmpty ? "Venue to be announced" : reviewed.venue)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)

                                    if let reviewedAt = reviewed.reviewedAt {
                                        Text("Reviewed \(reviewedAt.formatted(date: .abbreviated, time: .shortened))")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    HStack(spacing: 10) {
                                        Button("Edit") {
                                            selectedSubmissionForEditing = reviewed
                                        }
                                        .buttonStyle(.bordered)
                                        .controlSize(.small)

                                        Button("Delete", role: .destructive) {
                                            Task {
                                                await performDelete(for: reviewed)
                                            }
                                        }
                                        .buttonStyle(.bordered)
                                        .controlSize(.small)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                }
                .navigationTitle("Coordinator")
                .sheet(item: $selectedSubmissionForReview) { submission in
                    SubmissionReviewSheet(submission: submission) { action, reviewerName, notes in
                        store.reviewSubmission(
                            submission.id,
                            action: action,
                            reviewerName: reviewerName,
                            notes: notes
                        )
                        if let refreshed = store.moderatedSubmissions.first(where: { $0.id == submission.id }),
                           refreshed.status == .pending || refreshed.status == .needsChanges {
                            selectedSubmissionForReview = refreshed
                        } else {
                            selectedSubmissionForReview = nil
                        }
                    }
                }
                .sheet(item: $selectedSubmissionForEditing) { submission in
                    SubmissionEditorSheet(
                        submission: submission,
                        onSave: { updatedSubmission in
                            try await store.updateSubmission(submission.id, with: updatedSubmission)
                        },
                        onSubmit: { updatedSubmission in
                            try await store.resubmitSubmission(submission.id, with: updatedSubmission)
                        },
                        onDelete: {
                            try await store.deleteSubmission(submission.id)
                        }
                    )
                }
                .alert("Coordinator Update", isPresented: $showsCoordinatorAlert) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text(coordinatorAlertMessage)
                }
            } else {
                ContentUnavailableView(
                    "Coordinator Locked",
                    systemImage: "lock.shield",
                    description: Text("Open Coordinator Access from Settings, sign in with an approved admin account, and unlock with the app passcode first.")
                )
            }
        }
    }

    @MainActor
    private func performDelete(for submission: ModeratedEventSubmission) async {
        do {
            try await store.deleteSubmission(submission.id)
        } catch {
            coordinatorAlertMessage = error.localizedDescription
            showsCoordinatorAlert = true
        }
    }

    @MainActor
    private func performResubmit(for submission: ModeratedEventSubmission, with updatedSubmission: EventSubmission) async {
        do {
            try await store.resubmitSubmission(submission.id, with: updatedSubmission)
        } catch {
            coordinatorAlertMessage = error.localizedDescription
            showsCoordinatorAlert = true
        }
    }
}

private struct CoordinatorSubmissionRow: View {
    let submission: ModeratedEventSubmission
    let onReview: () -> Void
    let onEdit: () -> Void
    let onDelete: () async -> Void
    let onSubmit: () async -> Void
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(submission.title.isEmpty ? "Untitled submission" : submission.title)
                        .font(.headline)
                        .foregroundStyle(AppTheme.ink)

                    Text(submission.venue.isEmpty ? "Venue to be announced" : submission.venue)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 8)

                SubmissionStatusBadge(status: submission.status)
            }

            Text("Submitted \(submission.createdAt.formatted(date: .abbreviated, time: .shortened))")
                .font(.caption)
                .foregroundStyle(.secondary)

            if let latestReview = submission.latestReviewEntry {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Latest review")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppTheme.brandRedDark)
                    Text(latestReview.notes.isEmpty ? latestReview.action.title : latestReview.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 10) {
                    actionButtons
                }

                VStack(alignment: .leading, spacing: 8) {
                    actionButtons
                }
            }
        }
        .padding(.vertical, 4)
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button("Delete", role: .destructive) {
                Task {
                    await onDelete()
                }
            }
        }
    }

    @ViewBuilder
    private var actionButtons: some View {
        Button("Review") {
            onReview()
        }
        .buttonStyle(.borderedProminent)
        .tint(AppTheme.brandRed)
        .controlSize(dynamicTypeSize.isAccessibilitySize ? .regular : .small)

        Button(submission.status == .needsChanges ? "Edit" : "Edit Details") {
            onEdit()
        }
        .buttonStyle(.bordered)
        .controlSize(dynamicTypeSize.isAccessibilitySize ? .regular : .small)

        if submission.status == .needsChanges {
            Button("Submit") {
                Task {
                    await onSubmit()
                }
            }
            .buttonStyle(.bordered)
            .controlSize(dynamicTypeSize.isAccessibilitySize ? .regular : .small)
        }
    }
}

struct SubmissionEditorSheet: View {
    let submission: ModeratedEventSubmission
    let onSave: (EventSubmission) async throws -> Void
    let onSubmit: (EventSubmission) async throws -> Void
    let onDelete: () async throws -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var draft: EventSubmission
    @State private var isWorking = false
    @State private var editorAlertTitle = ""
    @State private var editorAlertMessage = ""
    @State private var showsEditorAlert = false
    @State private var showsDeleteConfirmation = false

    init(
        submission: ModeratedEventSubmission,
        onSave: @escaping (EventSubmission) async throws -> Void,
        onSubmit: @escaping (EventSubmission) async throws -> Void,
        onDelete: @escaping () async throws -> Void
    ) {
        self.submission = submission
        self.onSave = onSave
        self.onSubmit = onSubmit
        self.onDelete = onDelete
        _draft = State(initialValue: submission.submission)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Event Basics") {
                    TextField("Title", text: $draft.title)
                    Picker("Type", selection: $draft.type) {
                        ForEach(EventType.allCases) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    DatePicker("Date", selection: $draft.date)
                    Toggle("Add a rain date", isOn: $draft.hasRainDate)
                    if draft.hasRainDate {
                        DatePicker("Rain Date", selection: $draft.rainDate)
                    }
                    Toggle("Vendors will be present", isOn: $draft.hasVendors)
                }

                Section("Location") {
                    TextField("Venue", text: $draft.venue)
                    TextField("Address", text: $draft.address)
                    TextField("City", text: $draft.city)
                    TextField("State", text: $draft.state)
                    TextField("ZIP", text: $draft.zip)
                }

                Section("Contact") {
                    TextField("Contact Name", text: $draft.contactName)
                    TextField("Contact Email", text: $draft.contactEmail)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                    TextField("Contact Phone", text: $draft.contactPhone)
                    TextField("Website", text: $draft.websiteURL)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                }

                Section("Fees and Notes") {
                    TextField("Entry Fee", text: $draft.entryFee)
                    TextField("Show Car Fee", text: $draft.showCarFee)
                    TextField("Weather outlook", text: $draft.weatherSummary)
                    TextField("Notes", text: $draft.notes, axis: .vertical)
                        .lineLimit(3...8)
                }

                Section("Photos and Review") {
                    TextField("Photo URLs", text: $draft.photoURLsText, axis: .vertical)
                        .lineLimit(3...6)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    TextField("Coordinator notes", text: $draft.editRequestNotes, axis: .vertical)
                        .lineLimit(2...5)
                }

                if let latestReview = submission.latestReviewEntry {
                    Section("Latest Review") {
                        Text(latestReview.reviewerName)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppTheme.ink)

                        if !latestReview.notes.isEmpty {
                            Text(latestReview.notes)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Edit Submission")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }

                ToolbarItemGroup(placement: .confirmationAction) {
                    Button("Save") {
                        Task {
                            await save()
                        }
                    }
                    .disabled(!canSave || isWorking)

                    Button("Submit") {
                        Task {
                            await submit()
                        }
                    }
                    .disabled(!canSave || isWorking)
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button("Delete Submission", role: .destructive) {
                    showsDeleteConfirmation = true
                }
                .buttonStyle(.bordered)
                .controlSize(.regular)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity, alignment: .center)
                .background(.ultraThinMaterial)
            }
            .confirmationDialog("Delete this submission?", isPresented: $showsDeleteConfirmation) {
                Button("Delete Submission", role: .destructive) {
                    Task {
                        await delete()
                    }
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This removes the submission from the coordinator queue and the shared backend.")
            }
            .alert(editorAlertTitle, isPresented: $showsEditorAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(editorAlertMessage)
            }
        }
    }

    private var canSave: Bool {
        !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !draft.venue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !draft.contactEmail.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    @MainActor
    private func save() async {
        isWorking = true
        defer { isWorking = false }

        do {
            try await onSave(draft)
            dismiss()
        } catch {
            editorAlertTitle = "Save Problem"
            editorAlertMessage = error.localizedDescription
            showsEditorAlert = true
        }
    }

    @MainActor
    private func submit() async {
        isWorking = true
        defer { isWorking = false }

        do {
            try await onSubmit(draft)
            dismiss()
        } catch {
            editorAlertTitle = "Submit Problem"
            editorAlertMessage = error.localizedDescription
            showsEditorAlert = true
        }
    }

    @MainActor
    private func delete() async {
        isWorking = true
        defer { isWorking = false }

        do {
            try await onDelete()
            dismiss()
        } catch {
            editorAlertTitle = "Delete Problem"
            editorAlertMessage = error.localizedDescription
            showsEditorAlert = true
        }
    }
}

struct SubmissionStatusBadge: View {
    let status: SubmissionReviewStatus

    var body: some View {
        Label(status.title, systemImage: status.symbol)
            .font(.caption.weight(.semibold))
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Capsule().fill(backgroundColor))
    }

    private var foregroundColor: Color {
        switch status {
        case .pending:
            return AppTheme.brandRedDark
        case .needsChanges:
            return Color.orange
        case .approved:
            return Color.green
        case .rejected:
            return AppTheme.brandRed
        }
    }

    private var backgroundColor: Color {
        switch status {
        case .pending:
            return AppTheme.brandRedSoft
        case .needsChanges:
            return Color.orange.opacity(0.16)
        case .approved:
            return Color.green.opacity(0.16)
        case .rejected:
            return AppTheme.brandRedSoft
        }
    }
}

private struct SubmissionModerationAssist {
    let summary: String
    let highlights: [String]
    let missingDetails: [String]
    let suggestedAction: SubmissionReviewAction
    let suggestedNotes: String

    static func analyze(_ moderatedSubmission: ModeratedEventSubmission) -> SubmissionModerationAssist {
        let submission = moderatedSubmission.submission
        let title = submission.title.trimmingCharacters(in: .whitespacesAndNewlines)
        let venue = submission.venue.trimmingCharacters(in: .whitespacesAndNewlines)
        let address = submission.address.trimmingCharacters(in: .whitespacesAndNewlines)
        let city = submission.city.trimmingCharacters(in: .whitespacesAndNewlines)
        let zip = submission.zip.trimmingCharacters(in: .whitespacesAndNewlines)
        let contactName = submission.contactName.trimmingCharacters(in: .whitespacesAndNewlines)
        let contactEmail = submission.contactEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        let contactPhone = submission.contactPhone.trimmingCharacters(in: .whitespacesAndNewlines)
        let websiteURL = submission.websiteURL.trimmingCharacters(in: .whitespacesAndNewlines)
        let notes = submission.notes.trimmingCharacters(in: .whitespacesAndNewlines)
        let moderationNotes = moderatedSubmission.moderationNotes.trimmingCharacters(in: .whitespacesAndNewlines)
        let photos = moderatedSubmission.attachedPhotoURLs

        var highlights: [String] = []
        var missingDetails: [String] = []
        var criticalGaps = 0

        if !title.isEmpty {
            highlights.append("A clear title is included.")
        } else {
            missingDetails.append("Add an event title.")
            criticalGaps += 1
        }

        if !venue.isEmpty {
            highlights.append("Venue information is present.")
        } else {
            missingDetails.append("Add the venue or hosting location.")
            criticalGaps += 1
        }

        if !address.isEmpty || !city.isEmpty || !zip.isEmpty {
            highlights.append("Location details are included for attendees.")
        } else {
            missingDetails.append("Add an address, city, or ZIP so attendees know where to go.")
            criticalGaps += 1
        }

        if !contactEmail.isEmpty || !contactPhone.isEmpty {
            highlights.append("At least one contact method is available.")
        } else {
            missingDetails.append("Add an email or phone number for follow-up questions.")
            criticalGaps += 1
        }

        if !contactName.isEmpty {
            highlights.append("A contact name is included.")
        } else {
            missingDetails.append("Add the best contact name for this event.")
        }

        if !websiteURL.isEmpty {
            highlights.append("A website or event link is included.")
        }

        if !submission.entryFee.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !submission.showCarFee.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            highlights.append("Fee details are listed.")
        }

        if submission.hasVendors {
            highlights.append("The submission notes that vendors will be present.")
        }

        if submission.hasRainDate {
            highlights.append("A rain date has been provided.")
        }

        if !photos.isEmpty {
            highlights.append(photos.count == 1 ? "One event photo is attached." : "\(photos.count) event photos are attached.")
        } else {
            missingDetails.append("Consider adding a photo to help promote the event.")
        }

        if notes.isEmpty && moderationNotes.isEmpty {
            missingDetails.append("Add a short description or context so reviewers understand the event.")
        } else {
            highlights.append("The submission includes extra context for reviewers.")
        }

        let suggestedAction: SubmissionReviewAction
        if criticalGaps >= 3 {
            suggestedAction = .reject
        } else if criticalGaps > 0 || missingDetails.count >= 3 {
            suggestedAction = .requestChanges
        } else {
            suggestedAction = .approve
        }

        let summaryVenue = venue.isEmpty ? "venue to be confirmed" : venue
        let summaryTitle = title.isEmpty ? "Untitled submission" : title
        let summary = "\(summaryTitle) is a \(submission.type.rawValue.lowercased()) scheduled for \(submission.date.formatted(date: .abbreviated, time: .shortened)) at \(summaryVenue)."

        let suggestedNotes: String
        switch suggestedAction {
        case .approve:
            suggestedNotes = "Submission looks complete and ready to publish."
        case .requestChanges:
            suggestedNotes = "Please update this submission before approval: " + missingDetails.prefix(3).map { $0.replacingOccurrences(of: "Add ", with: "") }.joined(separator: " ")
        case .reject:
            suggestedNotes = "This submission is missing several core event details and cannot be approved in its current form."
        }

        return SubmissionModerationAssist(
            summary: summary,
            highlights: Array(highlights.prefix(5)),
            missingDetails: Array(missingDetails.prefix(5)),
            suggestedAction: suggestedAction,
            suggestedNotes: suggestedNotes
        )
    }
}

struct SubmissionReviewSheet: View {
    let submission: ModeratedEventSubmission
    let onSubmitReview: (SubmissionReviewAction, String, String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var selectedAction: SubmissionReviewAction = .approve
    @State private var reviewerName = "Drive for Dana Team"
    @State private var reviewNotes = ""

    private var sortedReviewHistory: [SubmissionReviewEntry] {
        submission.reviewHistory.sorted { $0.createdAt > $1.createdAt }
    }

    private var moderationAssist: SubmissionModerationAssist {
        SubmissionModerationAssist.analyze(submission)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Submission") {
                    LabeledContent("Title") {
                        Text(submission.title.isEmpty ? "Untitled submission" : submission.title)
                    }
                    LabeledContent("Type") {
                        Text(submission.submission.type.rawValue)
                    }
                    LabeledContent("Venue") {
                        Text(submission.venue)
                    }
                    LabeledContent("Submitted") {
                        Text(submission.createdAt.formatted(date: .abbreviated, time: .shortened))
                    }
                    if !submission.contactEmail.isEmpty {
                        LabeledContent("Contact") {
                            Text(submission.contactEmail)
                        }
                    }
                }

                Section("Moderation Assist") {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Suggested Outcome")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(AppTheme.ink)
                            Spacer(minLength: 8)
                            SubmissionStatusBadge(status: moderationAssist.suggestedAction.resultStatus)
                        }

                        Text(moderationAssist.summary)
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        if !moderationAssist.highlights.isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Ready to review")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(AppTheme.brandRedDark)
                                ForEach(moderationAssist.highlights, id: \.self) { item in
                                    Label(item, systemImage: "checkmark.circle")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }

                        if !moderationAssist.missingDetails.isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Missing or unclear")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.orange)
                                ForEach(moderationAssist.missingDetails, id: \.self) { item in
                                    Label(item, systemImage: "exclamationmark.triangle")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }

                        Button("Use Suggested Review") {
                            selectedAction = moderationAssist.suggestedAction
                            if reviewNotes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                reviewNotes = moderationAssist.suggestedNotes
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(AppTheme.brandRed)
                        .controlSize(.regular)
                    }
                    .padding(.vertical, 4)
                }

                Section("Review Decision") {
                    Picker("Action", selection: $selectedAction) {
                        ForEach(SubmissionReviewAction.allCases) { action in
                            Text(action.title).tag(action)
                        }
                    }

                    TextField("Reviewer name", text: $reviewerName)

                    TextField(notesPrompt, text: $reviewNotes, axis: .vertical)
                        .lineLimit(3...8)

                    if selectedAction == .requestChanges {
                        Text("Use this to capture the exact edits the submitter should make before approval.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                if !sortedReviewHistory.isEmpty {
                    Section("Review History") {
                        ForEach(sortedReviewHistory) { entry in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    SubmissionStatusBadge(status: entry.action.resultStatus)
                                    Spacer(minLength: 8)
                                    Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Text(entry.reviewerName)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(AppTheme.ink)

                                if !entry.notes.isEmpty {
                                    Text(entry.notes)
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
            .navigationTitle("Review Event")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(selectedAction.title) {
                        onSubmitReview(selectedAction, reviewerName, reviewNotes)
                        dismiss()
                    }
                    .disabled(!canSubmitReview)
                }
            }
        }
    }

    private var canSubmitReview: Bool {
        let reviewer = reviewerName.trimmingCharacters(in: .whitespacesAndNewlines)
        let notes = reviewNotes.trimmingCharacters(in: .whitespacesAndNewlines)
        if selectedAction.requiresNotes {
            return !reviewer.isEmpty && !notes.isEmpty
        }
        return !reviewer.isEmpty
    }

    private var notesPrompt: String {
        switch selectedAction {
        case .approve:
            return "Optional approval notes"
        case .requestChanges:
            return "Required changes for the submitter"
        case .reject:
            return "Reason for rejection"
        }
    }
}

struct EventRow: View {
    let event: Event
    let isFavorite: Bool
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let compact = LayoutGuide.isCompact(width: UIScreen.main.bounds.width, dynamicTypeSize: dynamicTypeSize)
        let padding = LayoutGuide.cardPadding(for: UIScreen.main.bounds.width, dynamicTypeSize: dynamicTypeSize)

        VStack(alignment: .leading, spacing: compact ? 12 : 14) {
            if let firstPhotoURL = event.galleryPhotoURLs.first {
                EventPhotoThumbnail(photoURL: firstPhotoURL)
            }

            ViewThatFits(in: .horizontal) {
                wideEventRowContent
                compactEventRowContent
            }
        }
        .padding(padding)
        .background(
            RoundedRectangle(cornerRadius: compact ? 20 : 24)
                .fill(AppTheme.elevatedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: compact ? 20 : 24)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: compact ? 12 : 18, y: compact ? 6 : 8)
        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
        .listRowBackground(Color.clear)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(accessibilitySummary)
    }

    private var wideEventRowContent: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 12) {
                dateBadge

                eventSummary
            }
            eventMetaPills
        }
    }

    private var compactEventRowContent: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 12) {
                dateBadge

                favoriteIndicator
            }

            eventSummary
            eventMetaPills
        }
    }

    private var dateBadge: some View {
        VStack(spacing: 4) {
            Text(event.date.formatted(.dateTime.month(.abbreviated)).uppercased())
                .font(.caption.bold())
            Text(event.date.formatted(.dateTime.day()))
                .font(.title3.bold())
        }
        .foregroundStyle(.white)
        .frame(width: 58, height: 62)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [AppTheme.brandRed, AppTheme.brandRedDark],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .accessibilityHidden(true)
    }

    private var eventSummary: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                Label(event.type.rawValue, systemImage: event.type.symbol)
                    .font(.caption.bold())
                    .foregroundStyle(AppTheme.brandRedDark)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(AppTheme.brandRedSoft))

                Spacer(minLength: 8)

                favoriteIndicator
            }

            Text(event.title)
                .font(.headline)
                .foregroundStyle(AppTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Label(event.date.formatted(date: .abbreviated, time: .shortened), systemImage: "calendar")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if !event.venue.isEmpty {
                Label(event.venue, systemImage: "mappin")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }

    @ViewBuilder
    private var favoriteIndicator: some View {
        if isFavorite {
            Image(systemName: "heart.fill")
                .foregroundStyle(AppTheme.brandRed)
                .accessibilityLabel("Saved")
        } else {
            Image(systemName: "arrow.up.forward.circle.fill")
                .foregroundStyle(AppTheme.brandRed.opacity(0.55))
                .accessibilityHidden(true)
        }
    }

    @ViewBuilder
    private var eventMetaPills: some View {
        if event.hasVendors || !event.weatherSummary.isEmpty {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) {
                    if event.hasVendors {
                        Pill(text: "Vendors", systemImage: "storefront")
                    }
                    if !event.weatherSummary.isEmpty {
                        Pill(text: event.weatherSummary, systemImage: "cloud.sun")
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    if event.hasVendors {
                        Pill(text: "Vendors", systemImage: "storefront")
                    }
                    if !event.weatherSummary.isEmpty {
                        Pill(text: event.weatherSummary, systemImage: "cloud.sun")
                    }
                }
            }
        }
    }

    private var accessibilitySummary: String {
        let favoritePart = isFavorite ? ", saved" : ""
        return "\(event.title), \(event.type.rawValue), \(event.date.formatted(date: .complete, time: .shortened)), \(event.venue)\(favoritePart)"
    }
}

struct Pill: View {
    let text: String
    let systemImage: String

    var body: some View {
        Label(text, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .fixedSize(horizontal: false, vertical: true)
            .background(Capsule().fill(AppTheme.brandRedSoft))
    }
}

struct EventPhotoThumbnail: View {
    let photoURL: String

    var body: some View {
        EventRemoteImage(
            photoURL: photoURL,
            targetSize: CGSize(
                width: max(UIScreen.main.bounds.width - 48, 240),
                height: LayoutGuide.imageHeight(for: UIScreen.main.bounds.width)
            )
        ) {
            ZStack {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(AppTheme.brandRedSoft)

                Image(systemName: "photo")
                    .font(.title2)
                    .foregroundStyle(AppTheme.brandRedDark)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: LayoutGuide.imageHeight(for: UIScreen.main.bounds.width))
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
        .frame(height: LayoutGuide.galleryHeight(for: UIScreen.main.bounds.width))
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
            .foregroundStyle(AppTheme.brandRedDark)
        }
    }
}

struct EventRemoteImage<Placeholder: View>: View {
    let photoURL: String
    let targetSize: CGSize
    @ViewBuilder let placeholder: Placeholder
    @StateObject private var loader = EventImageLoader()

    var body: some View {
        ZStack {
            placeholder

            switch loader.phase {
            case .idle, .loading:
                ProgressView()
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                EmptyView()
            }
        }
        .clipped()
        .task(id: photoURL) {
            await loader.load(photoURL: photoURL, targetSize: targetSize)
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

    func load(photoURL: String, targetSize: CGSize) async {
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

                guard let image = Self.downsampledImage(data: data, targetSize: boundedTargetSize, scale: UIScreen.main.scale) else {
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

struct ActionTile: View {
    let title: String
    let systemImage: String
    let action: () -> Void
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: systemImage)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppTheme.brandRedDark)
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(AppTheme.ink)
            }
            .frame(maxWidth: .infinity, minHeight: dynamicTypeSize.isAccessibilitySize ? 72 : 64)
        }
        .buttonStyle(.plain)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(AppTheme.actionSurface)
        )
        .accessibilityHint("Opens \(title)")
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 10, y: 6)
    }
}

struct DetailInfoCard<Content: View>: View {
    let title: String
    let systemImage: String
    @ViewBuilder let content: Content
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: systemImage)
                .font(.headline)
            content
        }
        .padding(dynamicTypeSize.isAccessibilitySize ? 14 : 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(AppTheme.brandRedSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.brandRedBorder, lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 16, y: 8)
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
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: systemImage)
                .font(.caption.bold())
                .foregroundStyle(AppTheme.brandRedDark)

            Text(value)
                .font(.headline.bold())
                .foregroundStyle(AppTheme.ink)
                .lineLimit(2)
                .minimumScaleFactor(0.7)

            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, minHeight: dynamicTypeSize.isAccessibilitySize ? 84 : 92, alignment: .leading)
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(AppTheme.elevatedSurfaceSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(AppTheme.brandRedBorder.opacity(0.9), lineWidth: 1)
        )
        .shadow(color: AppTheme.cardShadow(for: colorScheme), radius: 12, y: 6)
    }
}

enum SampleData {
    static let events: [Event] = [
        Event(
            id: UUID(),
            type: .carShow,
            title: "Dana Memorial Spring Car Show",
            date: Calendar.current.date(byAdding: .day, value: 3, to: .now) ?? .now,
            rainDate: Calendar.current.date(byAdding: .day, value: 4, to: .now),
            venue: "Town Square",
            address: "123 Main Street",
            city: "Riverhead",
            state: "NY",
            zip: "11901",
            contactName: "Dana Team",
            contactEmail: "events@drivefordana.org",
            contactPhone: "6315551212",
            websiteURL: "https://www.drivefordana.org/",
            entryFee: "$10",
            showCarFee: "$20",
            hasVendors: true,
            notes: "Family-friendly show with awards, food trucks, and music.",
            weatherSummary: "Sunny, 68°",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_fa5c9d40290242d0b2f2fcf4f6b37d80~mv2.jpg",
                "https://static.wixstatic.com/media/13f699_50f2a0d69c354a069b48c252f12d94b6~mv2.jpeg"
            ]
        ),
        Event(
            id: UUID(),
            type: .cruiseNight,
            title: "Friday Night Cruise on the Peconic",
            date: Calendar.current.date(byAdding: .day, value: 5, to: .now) ?? .now,
            rainDate: nil,
            venue: "Peconic Avenue Lot",
            address: "45 Peconic Ave",
            city: "Riverhead",
            state: "NY",
            zip: "11901",
            contactName: "Cruise Committee",
            contactEmail: "events@drivefordana.org",
            contactPhone: "6315553434",
            websiteURL: "https://www.drivefordana.org/",
            entryFee: "Free",
            showCarFee: "Free",
            hasVendors: false,
            notes: "Bring classic cars, customs, and muscle cars. Spectators welcome.",
            weatherSummary: "Partly cloudy, 64°",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_ceb2f342c68c4ae2819dfa0fc7c0f580~mv2.jpeg",
                "https://static.wixstatic.com/media/13f699_3bccd9d0c22144429157064cd40ab663~mv2.jpeg"
            ]
        ),
        Event(
            id: UUID(),
            type: .carShow,
            title: "East End Charity Classics",
            date: Calendar.current.date(byAdding: .day, value: 10, to: .now) ?? .now,
            rainDate: nil,
            venue: "County Fairgrounds",
            address: "77 Fairground Rd",
            city: "Flanders",
            state: "NY",
            zip: "11901",
            contactName: "Charity Classics",
            contactEmail: "events@drivefordana.org",
            contactPhone: "6315558888",
            websiteURL: "https://www.drivefordana.org/",
            entryFee: "$5 spectators",
            showCarFee: "$15 entrants",
            hasVendors: true,
            notes: "Accessible layout with wider aisles and shaded seating areas.",
            weatherSummary: "Breezy, 70°",
            latitude: nil,
            longitude: nil,
            photoURLs: [
                "https://static.wixstatic.com/media/13f699_065873e42526486fb09a722fb1e24870~mv2.jpeg",
                "https://static.wixstatic.com/media/13f699_0d65bd1d825e42aa9195de1073ad9dff~mv2.jpeg"
            ]
        )
    ]
}
