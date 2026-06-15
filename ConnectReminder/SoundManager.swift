import Foundation
import AVFoundation

/// Manages interactive sound effects for Connect Reminder using programmatically synthesized wav files.
enum SoundEffect {
    case click
    case success
    
    private static var audioCache: [SoundEffect: Data] = [:]
    private static var audioPlayers: [SoundEffect: AVAudioPlayer] = [:]
    
    private func generateAudioData() -> Data {
        let sampleRate = 22050
        var samples: [Int16] = []
        
        switch self {
        case .click:
            // Soft wood-block button tap (duration: 0.04s)
            let duration = 0.04
            let numSamples = Int(Double(sampleRate) * duration)
            var phase = 0.0
            for i in 0..<numSamples {
                let t = Double(i) / Double(sampleRate)
                let f = 550.0 - 100.0 * (t / duration)
                phase += 2.0 * .pi * f / Double(sampleRate)
                let body = sin(phase) + 0.3 * sin(2.0 * phase) * exp(-100.0 * t)
                let strike = Double.random(in: -1.0...1.0) * exp(-280.0 * t) * 0.4
                let signal = body * exp(-55.0 * t) + strike
                let sample = Int16(signal * 12000.0)
                samples.append(sample)
            }
            
        case .success:
            // Plucked kalimba arpeggio (C5 -> E5 -> G5, duration: 0.45s)
            let duration = 0.45
            let numSamples = Int(Double(sampleRate) * duration)
            let noteTriggerTimes = [0.0, 0.14, 0.28]
            let noteFrequencies = [523.25, 659.25, 783.99]
            var tinePhases = [0.0, 0.0, 0.0]
            
            for i in 0..<numSamples {
                let t = Double(i) / Double(sampleRate)
                var mixedSignal = 0.0
                
                for noteIdx in 0..<3 {
                    let triggerT = noteTriggerTimes[noteIdx]
                    if t >= triggerT {
                        let noteT = t - triggerT
                        let freq = noteFrequencies[noteIdx]
                        tinePhases[noteIdx] += 2.0 * .pi * freq / Double(sampleRate)
                        let phase = tinePhases[noteIdx]
                        let h1 = sin(phase) * exp(-5.0 * noteT)
                        let h2 = sin(2.0 * phase) * exp(-18.0 * noteT) * 0.4
                        let h3 = sin(3.0 * phase) * exp(-35.0 * noteT) * 0.15
                        let strike = Double.random(in: -1.0...1.0) * exp(-120.0 * noteT) * 0.25
                        mixedSignal += h1 + h2 + h3 + strike
                    }
                }
                
                let masterAmp = min(1.0, 2.5 * (1.0 - (t / duration)))
                let sample = Int16(mixedSignal * masterAmp * 7000.0)
                samples.append(sample)
            }
        }
        
        return createWavContainer(samples: samples, sampleRate: sampleRate)
    }
    
    private func createWavContainer(samples: [Int16], sampleRate: Int) -> Data {
        let numSamples = samples.count
        let dataSize = numSamples * 2
        let headerSize = 44
        
        var header = Data(count: headerSize)
        header.replaceSubrange(0..<4, with: "RIFF".utf8)
        var fileSize = UInt32(dataSize + headerSize - 8)
        header.replaceSubrange(4..<8, with: withUnsafeBytes(of: &fileSize) { Data($0) })
        header.replaceSubrange(8..<12, with: "WAVE".utf8)
        
        header.replaceSubrange(12..<16, with: "fmt ".utf8)
        var formatSize = UInt32(16)
        header.replaceSubrange(16..<20, with: withUnsafeBytes(of: &formatSize) { Data($0) })
        var audioFormat = UInt16(1)
        header.replaceSubrange(20..<22, with: withUnsafeBytes(of: &audioFormat) { Data($0) })
        var numChannels = UInt16(1)
        header.replaceSubrange(22..<24, with: withUnsafeBytes(of: &numChannels) { Data($0) })
        var rate = UInt32(sampleRate)
        header.replaceSubrange(24..<28, with: withUnsafeBytes(of: &rate) { Data($0) })
        var byteRate = UInt32(sampleRate * 2)
        header.replaceSubrange(28..<32, with: withUnsafeBytes(of: &byteRate) { Data($0) })
        var blockAlign = UInt16(2)
        header.replaceSubrange(32..<34, with: withUnsafeBytes(of: &blockAlign) { Data($0) })
        var bitsPerSample = UInt16(16)
        header.replaceSubrange(34..<36, with: withUnsafeBytes(of: &bitsPerSample) { Data($0) })
        
        header.replaceSubrange(36..<40, with: "data".utf8)
        var dSize = UInt32(dataSize)
        header.replaceSubrange(40..<44, with: withUnsafeBytes(of: &dSize) { Data($0) })
        
        var wavData = Data(header)
        samples.withUnsafeBufferPointer { buffer in
            wavData.append(buffer)
        }
        
        return wavData
    }
    
    func play() {
        DispatchQueue.main.async {
            let session = AVAudioSession.sharedInstance()
            try? session.setCategory(.ambient, options: [])
            try? session.setActive(true)
            
            let data: Data
            if let cached = Self.audioCache[self] {
                data = cached
            } else {
                data = self.generateAudioData()
                Self.audioCache[self] = data
            }
            
            do {
                let player = try AVAudioPlayer(data: data)
                player.prepareToPlay()
                player.play()
                Self.audioPlayers[self] = player
            } catch {
                print("Failed to play synthesized sound effect: \(error)")
            }
        }
    }
}
