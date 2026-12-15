import SwiftUI

struct ContentView: View {
    @StateObject private var speech = SpeechManager()
    @StateObject private var gemini = GeminiService()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            CurriculumView(speech: speech)
                .tabItem {
                    Label("Giáo trình", systemImage: "book.fill")
                }
                .tag(0)

            VocabGrammarView(speech: speech)
                .tabItem {
                    Label("Từ vựng & NP", systemImage: "character.book.closed.fill")
                }
                .tag(1)

            AISkillsView(speech: speech, gemini: gemini)
                .tabItem {
                    Label("Luyện 4 KN AI", systemImage: "sparkles")
                }
                .tag(2)

            VoiceSettingsView(speech: speech, gemini: gemini)
                .tabItem {
                    Label("Giọng đọc & AI", systemImage: "slider.horizontal.3")
                }
                .tag(3)
        }
        .tint(Color(red: 0.25, green: 0.35, blue: 0.90))
    }
}

// MARK: - TAB 1: GIÁO TRÌNH TIẾNG HÀN TỔNG HỢP
struct CurriculumView: View {
    @ObservedObject var speech: SpeechManager
    @State private var selectedLevel = "Tất cả"
    let levels = ["Tất cả", "Sơ cấp 1", "Sơ cấp 2", "Trung cấp"]

    var filteredLessons: [LessonItem] {
        if selectedLevel == "Tất cả" { return CurriculumData.lessons }
        return CurriculumData.lessons.filter { $0.level == selectedLevel }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(levels, id: \.self) { lvl in
                            Button {
                                selectedLevel = lvl
                            } label: {
                                Text(lvl)
                                    .font(.subheadline.bold())
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedLevel == lvl ? Color.blue : Color(.systemGray6))
                                    .foregroundColor(selectedLevel == lvl ? .white : .primary)
                                    .clipShape(Capsule())
                            }
                        }
                    }
                    .padding()
                }

                List(filteredLessons) { lesson in
                    NavigationLink(destination: LessonDetailView(lesson: lesson, speech: speech)) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(lesson.level)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.blue.opacity(0.15))
                                    .foregroundColor(.blue)
                                    .cornerRadius(6)
                                Text(lesson.koreanTitle)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Text(lesson.title)
                                .font(.headline)
                            Text(lesson.objective)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Tiếng Hàn Tổng Hợp")
        }
    }
}

struct LessonDetailView: View {
    let lesson: LessonItem
    @ObservedObject var speech: SpeechManager

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Hội thoại
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Label("Hội thoại chuẩn", systemImage: "bubble.left.and.bubble.right.fill")
                            .font(.headline)
                        Spacer()
                        Button {
                            let fullText = lesson.dialogue.map { $0.korean }.joined(separator: " ")
                            speech.speak(fullText)
                        } label: {
                            Label("Nghe cả bài", systemImage: "speaker.wave.2.fill")
                                .font(.caption.bold())
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .clipShape(Capsule())
                        }
                    }

                    ForEach(lesson.dialogue) { line in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(line.speaker)
                                    .font(.caption.bold())
                                    .foregroundColor(.blue)
                                Spacer()
                                Button {
                                    speech.speak(line.korean)
                                } label: {
                                    Image(systemName: "speaker.wave.2.circle.fill")
                                        .font(.title3)
                                        .foregroundColor(.blue)
                                }
                                Button {
                                    speech.speak(line.korean, slow: true)
                                } label: {
                                    Text("0.7x")
                                        .font(.caption2.bold())
                                        .padding(4)
                                        .background(Color.orange.opacity(0.2))
                                        .foregroundColor(.orange)
                                        .cornerRadius(4)
                                }
                            }
                            Text(line.korean)
                                .font(.body.bold())
                            Text(line.romanization)
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(line.vietnamese)
                                .font(.subheadline)
                                .foregroundColor(.primary.opacity(0.85))
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                    }
                }

                // Ngữ pháp
                VStack(alignment: .leading, spacing: 12) {
                    Label("Ngữ pháp trọng tâm", systemImage: "text.book.closed.fill")
                        .font(.headline)
                    ForEach(lesson.grammarPoints) { gp in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(gp.title)
                                .font(.headline)
                                .foregroundColor(.indigo)
                            Text(gp.formula)
                                .font(.caption.monospaced())
                                .padding(8)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.indigo.opacity(0.1))
                                .cornerRadius(8)
                            Text(gp.explanation)
                                .font(.subheadline)
                            ForEach(gp.examples, id: \.ko) { ex in
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(ex.ko).font(.subheadline.bold())
                                        Text(ex.vi).font(.caption).foregroundColor(.secondary)
                                    }
                                    Spacer()
                                    Button {
                                        speech.speak(ex.ko)
                                    } label: {
                                        Image(systemName: "play.circle.fill")
                                            .font(.title3)
                                            .foregroundColor(.indigo)
                                    }
                                }
                            }
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - TAB 2: TỪ VỰNG & FLASHCARD & NGỮ PHÁP
struct VocabGrammarView: View {
    @ObservedObject var speech: SpeechManager
    @State private var selectedCategory = "Tất cả"
    @State private var isFlashcardMode = false
    @State private var cardIndex = 0
    @State private var isFlipped = false

    let categories = ["Tất cả", "Gia đình", "Trường học", "Ẩm thực", "Mua sắm", "Du lịch", "Công sở"]

    var filteredWords: [VocabWord] {
        let combined = CurriculumData.allVocabulary + CurriculumData.lessons.flatMap { $0.keyVocab }
        if selectedCategory == "Tất cả" { return combined }
        return combined.filter { $0.category == selectedCategory }
    }

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Chế độ", selection: $isFlashcardMode) {
                    Text("Danh sách từ vựng").tag(false)
                    Text("Flashcard lật thẻ").tag(true)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(categories, id: \.self) { cat in
                            Button {
                                selectedCategory = cat
                                cardIndex = 0
                                isFlipped = false
                            } label: {
                                Text(cat)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(selectedCategory == cat ? Color.blue : Color(.systemGray6))
                                    .foregroundColor(selectedCategory == cat ? .white : .primary)
                                    .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                if isFlashcardMode {
                    if !filteredWords.isEmpty {
                        let safeIndex = min(cardIndex, filteredWords.count - 1)
                        let word = filteredWords[safeIndex]
                        Spacer()
                        VStack(spacing: 16) {
                            Text("\(safeIndex + 1) / \(filteredWords.count)")
                                .font(.caption.bold())
                                .foregroundColor(.secondary)

                            ZStack {
                                RoundedRectangle(cornerRadius: 24)
                                    .fill(isFlipped ? Color.indigo.opacity(0.12) : Color.blue.opacity(0.12))
                                    .frame(height: 260)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 24)
                                            .stroke(isFlipped ? Color.indigo : Color.blue, lineWidth: 2)
                                    )

                                VStack(spacing: 12) {
                                    if !isFlipped {
                                        Text(word.category)
                                            .font(.caption.bold())
                                            .foregroundColor(.blue)
                                        Text(word.korean)
                                            .font(.system(size: 36, weight: .bold))
                                        Button {
                                            speech.speak(word.korean)
                                        } label: {
                                            Label("Nghe phát âm", systemImage: "speaker.wave.2.fill")
                                                .font(.subheadline.bold())
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 8)
                                                .background(Color.blue)
                                                .foregroundColor(.white)
                                                .clipShape(Capsule())
                                        }
                                        Text("Chạm vào thẻ để lật nghĩa")
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    } else {
                                        Text(word.vietnamese)
                                            .font(.title2.bold())
                                            .foregroundColor(.indigo)
                                        if !word.hanViet.isEmpty {
                                            Text("Hán Việt: \(word.hanViet)")
                                                .font(.caption.bold())
                                                .foregroundColor(.orange)
                                        }
                                        Divider().padding(.horizontal, 30)
                                        Text(word.exampleKo)
                                            .font(.body.bold())
                                        Text(word.exampleVi)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                .padding()
                            }
                            .padding(.horizontal)
                            .onTapGesture {
                                withAnimation(.spring()) {
                                    isFlipped.toggle()
                                }
                            }

                            HStack(spacing: 30) {
                                Button {
                                    cardIndex = (safeIndex - 1 + filteredWords.count) % filteredWords.count
                                    isFlipped = false
                                } label: {
                                    Label("Trước", systemImage: "arrow.left.circle.fill")
                                        .font(.headline)
                                }
                                Button {
                                    cardIndex = (safeIndex + 1) % filteredWords.count
                                    isFlipped = false
                                } label: {
                                    Label("Tiếp", systemImage: "arrow.right.circle.fill")
                                        .font(.headline)
                                }
                            }
                        }
                        Spacer()
                    }
                } else {
                    List(filteredWords) { word in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(word.korean)
                                        .font(.headline)
                                    if !word.hanViet.isEmpty {
                                        Text("[\(word.hanViet)]")
                                            .font(.caption)
                                            .foregroundColor(.orange)
                                    }
                                }
                                Text(word.vietnamese)
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                                Text("\(word.exampleKo) — \(word.exampleVi)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Button {
                                speech.speak(word.korean)
                            } label: {
                                Image(systemName: "speaker.wave.2.circle.fill")
                                    .font(.title2)
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding(.vertical, 2)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Kho Từ Vựng & Ngữ Pháp")
        }
    }
}

// MARK: - TAB 3: LUYỆN 4 KỸ NĂNG VỚI AI
struct AISkillsView: View {
    @ObservedObject var speech: SpeechManager
    @ObservedObject var gemini: GeminiService
    @State private var mode = 0 // 0: Nói, 1: Viết, 2: Gia sư Chat

    // Speaking
    @State private var targetSentence = "안녕하세요? 오늘 날씨가 정말 좋네요."
    @State private var speakingFeedback = ""

    // Writing
    @State private var essayInput = ""
    @State private var writingFeedback = ""
    @State private var isAnalyzing = false

    // Tutor Chat
    @State private var chatInput = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(isUser: false, text: "안녕하세요! Tôi là Gia sư AI tiếng Hàn của bạn. Bạn muốn luyện giao tiếp tình huống nào hay hỏi ngữ pháp gì hôm nay?")
    ]

    var body: some View {
        NavigationStack {
            VStack {
                Picker("Kỹ năng", selection: $mode) {
                    Text("Luyện Nói").tag(0)
                    Text("Luyện Viết").tag(1)
                    Text("Gia Sư AI").tag(2)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                if mode == 0 {
                    ScrollView {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Câu mẫu luyện phát âm:")
                                    .font(.caption.bold())
                                    .foregroundColor(.secondary)
                                Text(targetSentence)
                                    .font(.title3.bold())
                                HStack {
                                    Button {
                                        speech.speak(targetSentence)
                                    } label: {
                                        Label("Nghe mẫu", systemImage: "speaker.wave.2.fill")
                                            .font(.subheadline.bold())
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 8)
                                            .background(Color.blue)
                                            .foregroundColor(.white)
                                            .clipShape(Capsule())
                                    }
                                    Button {
                                        let samples = [
                                            "안녕하세요? 오늘 날씨가 정말 좋네요.",
                                            "한국 음식을 아주 좋아해서 매일 먹어요.",
                                            "지하철역까지 어떻게 가야 해요?",
                                            "내일 친구와 같이 도서관에서 공부할 거예요."
                                        ]
                                        targetSentence = samples.randomElement() ?? targetSentence
                                        speech.recognizedText = ""
                                        speakingFeedback = ""
                                    } label: {
                                        Label("Đổi câu", systemImage: "arrow.triangle.2.circlepath")
                                            .font(.subheadline.bold())
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 8)
                                            .background(Color(.systemGray5))
                                            .foregroundColor(.primary)
                                            .clipShape(Capsule())
                                    }
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(16)

                            Button {
                                speech.requestPermissions { granted in
                                    if granted {
                                        if speech.isRecording {
                                            speech.stopRecording()
                                        } else {
                                            speech.startRecording()
                                        }
                                    }
                                }
                            } label: {
                                VStack(spacing: 8) {
                                    Image(systemName: speech.isRecording ? "stop.circle.fill" : "mic.circle.fill")
                                        .font(.system(size: 56))
                                        .foregroundColor(speech.isRecording ? .red : .blue)
                                    Text(speech.isRecording ? "Đang nghe... Bấm để dừng" : "Bấm để đọc tiếng Hàn")
                                        .font(.headline)
                                }
                                .padding()
                            }

                            if !speech.recognizedText.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Máy nhận diện giọng bạn:")
                                        .font(.caption.bold())
                                        .foregroundColor(.secondary)
                                    Text(speech.recognizedText)
                                        .font(.body.bold())
                                        .foregroundColor(.indigo)

                                    Button("Chấm điểm phát âm bằng AI") {
                                        Task {
                                            isAnalyzing = true
                                            let prompt = "So sánh câu tiếng Hàn mẫu: '\(targetSentence)' và câu người học đọc được nhận diện thành: '\(speech.recognizedText)'. Chấm điểm trên thang 100, chỉ ra âm tiết nào phát âm chưa chuẩn và hướng dẫn cách sửa bằng tiếng Việt ngắn gọn, dễ hiểu."
                                            speakingFeedback = (try? await gemini.generateResponse(prompt: prompt)) ?? "Lỗi kết nối AI"
                                            isAnalyzing = false
                                        }
                                    }
                                    .buttonStyle(.borderedProminent)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(.secondarySystemBackground))
                                .cornerRadius(12)
                            }

                            if isAnalyzing {
                                ProgressView("AI đang phân tích...")
                            }

                            if !speakingFeedback.isEmpty {
                                Text(speakingFeedback)
                                    .font(.subheadline)
                                    .padding()
                                    .background(Color.green.opacity(0.1))
                                    .cornerRadius(12)
                            }
                        }
                        .padding()
                    }
                } else if mode == 1 {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Nhập đoạn văn hoặc câu tiếng Hàn của bạn:")
                                .font(.headline)
                            TextEditor(text: $essayInput)
                                .frame(height: 140)
                                .padding(8)
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.3)))

                            Button {
                                guard !essayInput.isEmpty else { return }
                                Task {
                                    isAnalyzing = true
                                    let prompt = "Hãy chấm bài viết tiếng Hàn sau cho học viên Việt Nam: '\(essayInput)'. 1. Sửa lỗi chính tả, tiểu từ, chia đuôi câu. 2. Viết lại phiên bản tự nhiên như người bản xứ. 3. Giải thích ngắn gọn bằng tiếng Việt."
                                    writingFeedback = (try? await gemini.generateResponse(prompt: prompt)) ?? "Lỗi kết nối"
                                    isAnalyzing = false
                                }
                            } label: {
                                Label("Chấm lỗi & Sửa tự nhiên với AI", systemImage: "wand.and.stars")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }

                            if isAnalyzing { ProgressView("Đang chấm bài...") }

                            if !writingFeedback.isEmpty {
                                Text(writingFeedback)
                                    .font(.subheadline)
                                    .padding()
                                    .background(Color(.secondarySystemBackground))
                                    .cornerRadius(12)
                            }
                        }
                        .padding()
                    }
                } else {
                    VStack {
                        ScrollView {
                            LazyVStack(spacing: 12) {
                                ForEach(messages) { msg in
                                    HStack {
                                        if msg.isUser { Spacer() }
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(msg.text)
                                                .font(.subheadline)
                                            if !msg.isUser {
                                                Button {
                                                    speech.speak(msg.text)
                                                } label: {
                                                    Label("Đọc", systemImage: "speaker.wave.2.fill")
                                                        .font(.caption2.bold())
                                                }
                                            }
                                        }
                                        .padding(12)
                                        .background(msg.isUser ? Color.blue : Color(.secondarySystemBackground))
                                        .foregroundColor(msg.isUser ? .white : .primary)
                                        .cornerRadius(16)
                                        if !msg.isUser { Spacer() }
                                    }
                                }
                            }
                            .padding()
                        }

                        HStack {
                            TextField("Hỏi ngữ pháp hoặc chat tiếng Hàn...", text: $chatInput)
                                .textFieldStyle(.roundedBorder)
                            Button {
                                let userText = chatInput
                                guard !userText.isEmpty else { return }
                                chatInput = ""
                                messages.append(ChatMessage(isUser: true, text: userText))
                                Task {
                                    let prompt = "Bạn là gia sư tiếng Hàn thân thiện cho người Việt (theo giáo trình Tiếng Hàn Tổng Hợp). Hãy trả lời tin nhắn sau bằng tiếng Hàn kèm dịch nghĩa tiếng Việt rõ ràng: \(userText)"
                                    let reply = (try? await gemini.generateResponse(prompt: prompt)) ?? "Lỗi kết nối"
                                    messages.append(ChatMessage(isUser: false, text: reply))
                                }
                            } label: {
                                Image(systemName: "paperplane.fill")
                                    .padding(10)
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .clipShape(Circle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Luyện Kỹ Năng AI")
        }
    }
}

// MARK: - TAB 4: TÙY CHỈNH CAO ĐỘ GIỌNG ĐỌC & API KEY
struct VoiceSettingsView: View {
    @ObservedObject var speech: SpeechManager
    @ObservedObject var gemini: GeminiService

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Tùy chỉnh giọng đọc tiếng Hàn (Hết trầm)")) {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Cao độ giọng (Pitch):")
                            Spacer()
                            Text(String(format: "%.2fx", speech.voicePitch))
                                .bold()
                                .foregroundColor(.blue)
                        }
                        Slider(value: $speech.voicePitch, in: 0.8...1.6, step: 0.04)
                        Text("Mặc định được đặt ở 1.28x giúp giọng đọc sáng, thanh và rõ ràng hơn.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Tốc độ đọc (Rate):")
                            Spacer()
                            Text(String(format: "%.2f", speech.voiceRate))
                                .bold()
                                .foregroundColor(.blue)
                        }
                        Slider(value: $speech.voiceRate, in: 0.30...0.60, step: 0.02)
                    }

                    if !speech.availableKoreanVoices.isEmpty {
                        Picker("Chọn giọng hệ thống iOS", selection: $speech.selectedVoiceID) {
                            ForEach(speech.availableKoreanVoices, id: \.identifier) { voice in
                                Text("\(voice.name) (\(voice.quality == .enhanced ? "Chất lượng cao" : "Tiêu chuẩn"))")
                                    .tag(voice.identifier)
                            }
                        }
                    }

                    Button {
                        speech.speak("안녕하세요! 한국어 공부가 정말 재미있어요. 함께 열심히 공부합시다!")
                    } label: {
                        Label("Nghe thử giọng đọc hiện tại", systemImage: "speaker.wave.3.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }

                Section(header: Text("Cấu hình Gemini AI")) {
                    SecureField("Dán Gemini API Key của bạn vào đây", text: $gemini.apiKey)
                    Text("Lấy API Key miễn phí tại aistudio.google.com để bật tính năng chấm phát âm, sửa bài viết và gia sư chat.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Giọng đọc & Cài đặt")
        }
    }
}
