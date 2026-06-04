import SwiftUI

struct MainTabView: View {

    @State private var selectedTab = 0

    var body: some View {

        TabView(selection: $selectedTab) {

            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(0)

            NavigationStack {
                SearchView()
            }
            .tabItem {
                Label("Search", systemImage: "magnifyingglass")
            }
            .tag(1)

            NavigationStack {
                NotificationsView()
            }
            .tabItem {
                Label("Notifications", systemImage: "bell")
            }
            .tag(2)

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
            .tag(3)

            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("Profile", systemImage: "person.crop.circle")
            }
            .tag(4)
        }
        
        .tint(Color(red: 0.44, green: 0.15, blue: 0.63))
    }
}

#Preview("MainTabView – Employee") {
    let session = UserSession.shared
    session.currentUser = User(
        fullName: "Preview Employee",
        email: "employee@example.com",
        role: .employee,
        signupDate: Date()
    )
    return MainTabView()
}

#Preview("MainTabView – Manager") {
    let session = UserSession.shared
    session.currentUser = User(
        fullName: "Preview Manager",
        email: "manager@example.com",
        role: .manager,
        signupDate: Date()
    )
    return MainTabView()
}
