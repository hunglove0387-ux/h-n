import Foundation
import AVFoundation
import Speech
import Combine

class SpeechManager: NSObject, ObservableObject, AVSpeechSynthesizerDelegate {
    private let synthesizer = AVSpeechSynthesizer()
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "ko-KR"))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let audioEngine = AVAudioEngine()

    @Published var isSpeaking = false
    @Published var isRecording = false
    @Published var recognizedText = ""
    @Published var voicePitch: Float = 1.28 // Giọng cao, trong trẻo và tươi sáng hơn mặc định (1.0)
    @Published var voiceRate: Float = 0.48  // Tốc độ rõ ràng, dễ nghe cho người học
    @Published var selectedVoiceID: String = ""
    @Published var availableKoreanVoices: [AVSpeechSynthesisVoice] = []

    override init() {
        super.init()
        synthesizer.delegate = self
        loadKoreanVoices()
    }

    func loadKoreanVoices() {
        let voices = AVSpeechSynthesisVoice.speechVoices().filter { $0.language.starts(with: "ko") }
        self.availableKoreanVoices = voices
        // Ưu tiên giọng nữ chất lượng cao (Yuna / Sora / Enhanced) nếu có trên iOS
        if let preferred = voices.first(where: { $0.name.contains("Yuna") || $0.name.contains("Sora") || $0.quality == .enhanced }) ?? voices.first {
            self.selectedVoiceID = preferred.identifier
        }
    }

    func speak(_ text: String, slow: Bool = false) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.duckOthers])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("AudioSession error: \(error)")
        }

        let utterance = AVSpeechUtterance(string: text)
        if let voice = AVSpeechSynthesisVoice(identifier: selectedVoiceID) ?? AVSpeechSynthesisVoice(language: "ko-KR") {
            utterance.voice = voice
        }
        utterance.pitchMultiplier = voicePitch
        utterance.rate = slow ? 0.35 : voiceRate
        utterance.volume = 1.0

        isSpeaking = true
        synthesizer.speak(utterance)
    }

    func stopSpeaking() {
        synthesizer.stopSpeaking(at: .immediate)
        isSpeaking = false
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        DispatchQueue.main.async {
            self.isSpeaking = false
        }
    }

    // MARK: - Speech Recognition (Luyện Nói)
    func requestPermissions(completion: @escaping (Bool) -> Void) {
        SFSpeechRecognizer.requestAuthorization { status in
            AVAudioApplication.requestRecordPermission { micGranted in
                DispatchQueue.main.async {
                    completion(status == .authorized && micGranted)
                }
            }
        }
    }

    func startRecording() {
        if audioEngine.isRunning {
            stopRecording()
            return
        }
        recognizedText = ""
        recognitionTask?.cancel()
        recognitionTask = nil

        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            return
        }

        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
        guard let recognitionRequest = recognitionRequest else { return }
        recognitionRequest.shouldReportPartialResults = true

        let inputNode = audioEngine.inputNode
        recognitionTask = speechRecognizer?.recognitionTask(with: recognitionRequest) { [weak self] result, error in
            guard let self = self else { return }
            if let result = result {
                DispatchQueue.main.async {
                    self.recognizedText = result.bestTranscription.formattedString
                }
            }
            if error != nil || (result?.isFinal ?? false) {
                self.stopRecording()
            }
        }

        let recordingFormat = inputNode.outputFormat(forBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
            self.recognitionRequest?.append(buffer)
        }

        audioEngine.prepare()
        do {
            try audioEngine.start()
            isRecording = true
        } catch {
            isRecording = false
        }
    }

    func stopRecording() {
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        recognitionRequest?.endAudio()
        isRecording = false
    }
}
