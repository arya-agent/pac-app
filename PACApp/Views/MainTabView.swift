import SwiftUI

struct MainTabView: View {
    @Environment(AppViewModel.self) private var appVM
    @State private var scheduleVM = ScheduleViewModel()
    @State private var messagesVM = MessagesViewModel()
    @State private var photosVM = PhotosViewModel()
    @State private var showNamePrompt = false

    var body: some View {
        TabView {
            ScheduleView()
                .tabItem { Label("Schedule", systemImage: "calendar") }

            NowPlayingView()
                .tabItem { Label("Now Playing", systemImage: "play.circle.fill") }

            MessagesView()
                .tabItem { Label("Messages", systemImage: "bubble.left.and.bubble.right") }

            PhotosView()
                .tabItem { Label("Photos", systemImage: "photo.on.rectangle.angled") }

            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart.fill") }
        }
        .environment(scheduleVM)
        .environment(messagesVM)
        .environment(photosVM)
        .sheet(isPresented: $showNamePrompt) {
            DisplayNameView()
        }
        .onAppear {
            if !appVM.hasSetDisplayName {
                showNamePrompt = true
            }
        }
    }
}
