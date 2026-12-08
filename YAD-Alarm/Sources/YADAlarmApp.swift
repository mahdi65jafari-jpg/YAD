import SwiftUI

@main
struct YADAlarmApp: App {
    @State private var store = AlarmStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
                .preferredColorScheme(.dark)
                .environment(\.layoutDirection, .rightToLeft)
        }
    }
}
