import SwiftUI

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
