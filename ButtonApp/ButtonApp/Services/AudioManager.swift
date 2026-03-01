import AVFoundation

@Observable
class AudioManager {
    var currentlyPlayingId: UUID?
    private var audioPlayer: AVAudioPlayer?
    private var delegate: AudioPlayerDelegate?
    
    init() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }
    
    func togglePlayback(for sound: SoundItem) {
        if currentlyPlayingId == sound.id {
            stop()
        } else {
            stop()
            play(sound: sound)
        }
    }
    
    private func play(sound: SoundItem) {
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: sound.audioURL)
            delegate = AudioPlayerDelegate { [weak self] in
                Task { @MainActor in
                    self?.currentlyPlayingId = nil
                    self?.audioPlayer = nil
                }
            }
            audioPlayer?.delegate = delegate
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            currentlyPlayingId = sound.id
        } catch {
            print("Failed to play audio: \(error)")
        }
    }
    
    func stop() {
        audioPlayer?.stop()
        audioPlayer = nil
        currentlyPlayingId = nil
    }
}

class AudioPlayerDelegate: NSObject, AVAudioPlayerDelegate {
    var onFinish: () -> Void
    
    init(onFinish: @escaping () -> Void) {
        self.onFinish = onFinish
        super.init()
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        onFinish()
    }
}
