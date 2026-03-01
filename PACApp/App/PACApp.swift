import SwiftUI

@main
struct PACApp: App {
    @State private var appViewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(appViewModel)
                .task {
                    await NotificationService.shared.requestPermission()
                }
        }
    }
}
