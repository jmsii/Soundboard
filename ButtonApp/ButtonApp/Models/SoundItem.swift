import Foundation

struct SoundItem: Identifiable, Codable {
    let id: UUID
    var name: String
    let fileName: String
    let createdAt: Date
    
    init(id: UUID = UUID(), name: String, fileName: String, createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.fileName = fileName
        self.createdAt = createdAt
    }
    
    var audioURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
}
