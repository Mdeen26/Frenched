import SwiftUI

@main
struct FrenchedApp: App {
    @StateObject private var store = Store()
    @StateObject private var speaker = Speaker()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .environmentObject(speaker)
        }
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            LearnView().tabItem { Label("Learn", systemImage: "graduationcap.fill") }
            PracticeView().tabItem { Label("Practice", systemImage: "dumbbell.fill") }
            ReadView().tabItem { Label("Read", systemImage: "book.fill") }
            ReferenceView().tabItem { Label("Reference", systemImage: "text.magnifyingglass") }
            ProgressScreen().tabItem { Label("Progress", systemImage: "chart.bar.fill") }
        }
        .tint(.indigo)
    }
}
