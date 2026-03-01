import Foundation

@Observable
class PersistenceManager {
    var sounds: [SoundItem] = []
    
    private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private var jsonFileURL: URL {
        documentsDirectory.appendingPathComponent("sounds.json")
    }
    
    func loadSounds() {
        guard FileManager.default.fileExists(atPath: jsonFileURL.path) else {
            sounds = []
            return
        }
        do {
            let data = try Data(contentsOf: jsonFileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            sounds = try decoder.decode([SoundItem].self, from: data)
            sounds.sort { $0.createdAt < $1.createdAt }
        } catch {
            print("Failed to load sounds: \(error)")
            sounds = []
        }
    }
    
    private func saveSounds() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            encoder.outputFormatting = .prettyPrinted
            let data = try encoder.encode(sounds)
            let tempURL = documentsDirectory.appendingPathComponent("sounds.json.tmp")
            try data.write(to: tempURL, options: .atomic)
            if FileManager.default.fileExists(atPath: jsonFileURL.path) {
                try FileManager.default.removeItem(at: jsonFileURL)
            }
            try FileManager.default.moveItem(at: tempURL, to: jsonFileURL)
        } catch {
            print("Failed to save sounds: \(error)")
        }
    }
    
    @discardableResult
    func addSound(from sourceURL: URL) -> SoundItem {
        let uniqueFileName = "\(UUID().uuidString)_\(sourceURL.lastPathComponent)"
        let destinationURL = documentsDirectory.appendingPathComponent(uniqueFileName)
        do {
            try FileManager.default.copyItem(at: sourceURL, to: destinationURL)
        } catch {
            print("Failed to copy audio file: \(error)")
        }
        let nameWithoutExtension = sourceURL.deletingPathExtension().lastPathComponent
        let sound = SoundItem(name: nameWithoutExtension, fileName: uniqueFileName)
        sounds.append(sound)
        saveSounds()
        return sound
    }
    
    func deleteSound(_ item: SoundItem) {
        let fileURL = documentsDirectory.appendingPathComponent(item.fileName)
        try? FileManager.default.removeItem(at: fileURL)
        sounds.removeAll { $0.id == item.id }
        saveSounds()
    }
    
    func renameSound(_ item: SoundItem, to newName: String) {
        guard let index = sounds.firstIndex(where: { $0.id == item.id }) else { return }
        sounds[index].name = newName
        saveSounds()
    }
}
