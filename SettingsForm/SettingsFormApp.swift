//

import SwiftUI

@main
struct SettingsFormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        Settings {
            MySettingsView()
        }
    }
}

struct MySettingsView: View {
    var body: some View {
        ContentView()
    }
}
