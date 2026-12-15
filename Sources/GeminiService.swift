import Foundation
import Combine

class GeminiService: ObservableObject {
    @Published var apiKey: String {
        didSet {
            UserDefaults.standard.set(apiKey, forKey: "gemini_api_key")
        }
    }

    init() {
        self.apiKey = UserDefaults.standard.string(forKey: "gemini_api_key") ?? ""
    }

    func generateResponse(prompt: String) async throws -> String {
        let trimmedKey = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedKey.isEmpty else {
            return "⚠️ Bạn chưa nhập Gemini API Key trong tab Giọng đọc & AI. Vui lòng dán API Key miễn phí từ Google AI Studio để kích hoạt AI chấm bài và gia sư!"
        }

        let urlString = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=\(trimmedKey)"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "contents": [
                [
                    "parts": [
                        ["text": prompt]
                    ]
                ]
            ]
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)
        if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
           let candidates = json["candidates"] as? [[String: Any]],
           let first = candidates.first,
           let content = first["content"] as? [String: Any],
           let parts = content["parts"] as? [[String: Any]],
           let text = parts.first?["text"] as? String {
            return text
        } else if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let error = json["error"] as? [String: Any],
                  let message = error["message"] as? String {
            return "❌ Lỗi từ Gemini API: \(message)"
        }
        return "❌ Không nhận được phản hồi hợp lệ từ AI."
    }
}
