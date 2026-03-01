import SwiftUI

@main
struct ButtonAppApp: App {
    @State private var audioManager = AudioManager()
    @State private var persistenceManager = PersistenceManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView(audioManager: audioManager, persistenceManager: persistenceManager)
                .task {
                    persistenceManager.loadSounds()
                }
        }
    }
}
