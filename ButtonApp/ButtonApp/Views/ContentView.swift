import SwiftUI

struct ContentView: View {
    var audioManager: AudioManager
    var persistenceManager: PersistenceManager
    
    @State private var showingDocumentPicker = false
    @State private var showingRenameAlert = false
    @State private var renamingSound: SoundItem?
    @State private var newName = ""
    
    var body: some View {
        NavigationStack {
            Group {
                if persistenceManager.sounds.isEmpty {
                    EmptyStateView()
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))], spacing: 16) {
                            ForEach(persistenceManager.sounds) { sound in
                                SoundButtonView(
                                    sound: sound,
                                    isPlaying: audioManager.currentlyPlayingId == sound.id,
                                    onTap: {
                                        audioManager.togglePlayback(for: sound)
                                    },
                                    onRename: {
                                        renamingSound = sound
                                        newName = sound.name
                                        showingRenameAlert = true
                                    },
                                    onDelete: {
                                        if audioManager.currentlyPlayingId == sound.id {
                                            audioManager.stop()
                                        }
                                        persistenceManager.deleteSound(sound)
                                    }
                                )
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("ButtonApp")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingDocumentPicker = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingDocumentPicker) {
                DocumentPickerView { url in
                    persistenceManager.addSound(from: url)
                }
            }
            .alert("Umbenennen", isPresented: $showingRenameAlert) {
                TextField("Name", text: $newName)
                Button("OK") {
                    if let sound = renamingSound, !newName.isEmpty {
                        persistenceManager.renameSound(sound, to: newName)
                    }
                }
                Button("Abbrechen", role: .cancel) {}
            }
        }
    }
}
