// Intentionally left empty because the app entry point and views live in LongIslandCarShowApp.swift.
import SwiftUI

struct ContentView: View {
    var body: some View {
        RootTabView()
    }
}

#Preview {
    ContentView()
        .environmentObject(EventStore())
}
