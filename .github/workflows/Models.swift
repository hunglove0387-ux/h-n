import Foundation

struct LessonItem: Identifiable, Hashable {
    let id = UUID()
    let level: String
    let unitNumber: Int
    let title: String
    let koreanTitle: String
    let objective: String
    let dialogue: [DialogueLine]
    let keyVocab: [VocabWord]
    let grammarPoints: [GrammarPoint]
}

struct DialogueLine: Identifiable, Hashable {
    let id = UUID()
    let speaker: String
    let korean: String
    let romanization: String
    let vietnamese: String
}

struct VocabWord: Identifiable, Hashable {
    let id = UUID()
    let category: String
    let korean: String
    let hanViet: String
    let vietnamese: String
    let exampleKo: String
    let exampleVi: String
}

struct GrammarPoint: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let level: String
    let explanation: String
    let formula: String
    let examples: [(ko: String, vi: String)]
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let isUser: Bool
    let text: String
    let timestamp = Date()
}

struct CurriculumData {
    static let lessons: [LessonItem] = [
        LessonItem(
            level: "Sơ cấp 1",
            unitNumber: 1,
            title: "Bài 1: Giới thiệu bản thân",
            koreanTitle: "제1과: 자기소개",
            objective: "Chào hỏi, giới thiệu tên, quốc tịch, nghề nghiệp theo Giáo trình Tiếng Hàn Tổng Hợp 1.",
            dialogue: [
                DialogueLine(speaker: "Minh", korean: "안녕하세요? 저는 민이라고 합니다.", romanization: "Annyeonghaseyo? Jeoneun Min-irago hamnida.", vietnamese: "Xin chào? Tôi tên là Minh."),
                DialogueLine(speaker: "Jisoo", korean: "안녕하세요? 저는 지수예요. 베트남 사람이에요?", romanization: "Annyeonghaseyo? Jeoneun Jisuyeyo. Beteunam saramieyo?", vietnamese: "Xin chào? Tôi là Jisoo. Bạn là người Việt Nam phải không?"),
                DialogueLine(speaker: "Minh", korean: "네, 베트남 사람이에요. 대학생이에요.", romanization: "Ne, Beteunam saramieyo. Daehaksaengieyo.", vietnamese: "Vâng, tôi là người Việt Nam. Tôi là sinh viên đại học.")
            ],
            keyVocab: [
                VocabWord(category: "Trường học", korean: "학생", hanViet: "Học sinh", vietnamese: "Học sinh, sinh viên", exampleKo: "저는 고등학생이에요.", exampleVi: "Tôi là học sinh cấp 3."),
                VocabWord(category: "Trường học", korean: "선생님", hanViet: "Tiên sinh", vietnamese: "Giáo viên", exampleKo: "한국어 선생님이 친절해요.", exampleVi: "Giáo viên tiếng Hàn rất thân thiện."),
                VocabWord(category: "Gia đình", korean: "사람", hanViet: "Nhân", vietnamese: "Người", exampleKo: "베트남 사람입니다.", exampleVi: "Tôi là người Việt Nam.")
            ],
            grammarPoints: [
                GrammarPoint(
                    title: "N + 이에요 / 예요 (Là...)",
                    level: "Sơ cấp 1",
                    explanation: "Đuôi câu trần thuật/nghi vấn lịch sự thân mật. Danh từ có patchim + 이에요, không patchim + 예요.",
                    formula: "Danh từ (có patchim) + 이에요 | Danh từ (không patchim) + 예요",
                    examples: [
                        ("저는 학생이에요.", "Tôi là học sinh."),
                        ("이것은 사과예요.", "Cái này là quả táo.")
                    ]
                )
            ]
        ),
        LessonItem(
            level: "Sơ cấp 1",
            unitNumber: 2,
            title: "Bài 2: Trường học & Đồ vật",
            koreanTitle: "제2과: 학교와 물건",
            objective: "Hỏi đáp vị trí đồ vật trong lớp học và sử dụng đại từ chỉ định.",
            dialogue: [
                DialogueLine(speaker: "Lan", korean: "여기가 어디예요?", romanization: "Yeogiga eodiyeyo?", vietnamese: "Đây là đâu vậy?"),
                DialogueLine(speaker: "Minjun", korean: "여기는 도서관이에요. 책이 아주 많아요.", romanization: "Yeogineun doseogwanieyo. Chaegi aju manayo.", vietnamese: "Đây là thư viện. Có rất nhiều sách."),
                DialogueLine(speaker: "Lan", korean: "저것은 한국어 사전이에요?", romanization: "Jeogeoseun hangugeo sajeonieyo?", vietnamese: "Cái kia là từ điển tiếng Hàn phải không?")
            ],
            keyVocab: [
                VocabWord(category: "Trường học", korean: "도서관", hanViet: "Đồ thư quán", vietnamese: "Thư viện", exampleKo: "도서관에서 공부해요.", exampleVi: "Tôi học bài ở thư viện."),
                VocabWord(category: "Trường học", korean: "사전", hanViet: "Từ điển", vietnamese: "Từ điển", exampleKo: "한국어 사전이 있어요.", exampleVi: "Tôi có từ điển tiếng Hàn.")
            ],
            grammarPoints: [
                GrammarPoint(
                    title: "N + 이/가 있어요 / 없어요 (Có / Không có)",
                    level: "Sơ cấp 1",
                    explanation: "Biểu thị sự tồn tại hoặc sở hữu của người/vật.",
                    formula: "Danh từ + 이/가 있어요 (có) / 없어요 (không có)",
                    examples: [
                        ("교실에 컴퓨터가 있어요.", "Trong phòng học có máy tính."),
                        ("시간이 없어요.", "Tôi không có thời gian.")
                    ]
                )
            ]
        ),
        LessonItem(
            level: "Sơ cấp 1",
            unitNumber: 4,
            title: "Bài 4: Mua sắm & Giá cả",
            koreanTitle: "제4과: 쇼핑과 가격",
            objective: "Hỏi giá tiền, đếm số thuần Hàn và Hán Hàn khi đi mua sắm.",
            dialogue: [
                DialogueLine(speaker: "Khách", korean: "이 사과 얼마예요?", romanization: "I sagwa eolmayeyo?", vietnamese: "Quả táo này bao nhiêu tiền?"),
                DialogueLine(speaker: "Chủ quán", korean: "한 개에 이천 원이에요. 아주 맛있어요.", romanization: "Han gaee icheon wonieyo. Aju masisseoyo.", vietnamese: "Một quả 2.000 won. Rất ngon đấy ạ."),
                DialogueLine(speaker: "Khách", korean: "그럼 사과 세 개 주세요.", romanization: "Geureom sagwa se gae juseyo.", vietnamese: "Vậy cho tôi 3 quả táo nhé.")
            ],
            keyVocab: [
                VocabWord(category: "Mua sắm", korean: "얼마", hanViet: "", vietnamese: "Bao nhiêu (tiền)", exampleKo: "모두 얼마예요?", exampleVi: "Tất cả bao nhiêu tiền ạ?"),
                VocabWord(category: "Ẩm thực", korean: "사과", hanViet: "Sa quả", vietnamese: "Quả táo", exampleKo: "사과가 달아요.", exampleVi: "Quả táo ngọt.")
            ],
            grammarPoints: [
                GrammarPoint(
                    title: "N + 주세요 (Hãy cho tôi...)",
                    level: "Sơ cấp 1",
                    explanation: "Dùng để yêu cầu hoặc gọi món một cách lịch sự.",
                    formula: "Danh từ + (Số lượng) + 주세요",
                    examples: [
                        ("김밥 두 줄 주세요.", "Cho tôi 2 cuộn kimbap."),
                        ("물 좀 주세요.", "Cho tôi xin chút nước.")
                    ]
                )
            ]
        ),
        LessonItem(
            level: "Sơ cấp 2",
            unitNumber: 1,
            title: "Bài 1 (SC2): Quê hương & Thời tiết",
            koreanTitle: "제1과: 고향과 날씨",
            objective: "Miêu tả thời tiết bốn mùa và khí hậu Việt Nam - Hàn Quốc.",
            dialogue: [
                DialogueLine(speaker: "Hana", korean: "하노이 날씨가 어때요?", romanization: "Hanoi nalssiga eottaeyo?", vietnamese: "Thời tiết Hà Nội thế nào?"),
                DialogueLine(speaker: "Nam", korean: "요즘은 가을이라서 날씨가 선선하고 좋아요.", romanization: "Yojeumeun gaeuriraseo nalssiga seonseonhago joayo.", vietnamese: "Dạo này là mùa thu nên thời tiết mát mẻ và dễ chịu.")
            ],
            keyVocab: [
                VocabWord(category: "Du lịch", korean: "날씨", hanViet: "", vietnamese: "Thời tiết", exampleKo: "오늘 날씨가 맑아요.", exampleVi: "Hôm nay thời tiết trong xanh."),
                VocabWord(category: "Du lịch", korean: "선선하다", hanViet: "", vietnamese: "Mát mẻ", exampleKo: "가을 바람이 선선해요.", exampleVi: "Gió mùa thu mát mẻ.")
            ],
            grammarPoints: [
                GrammarPoint(
                    title: "A/V + 아서/어서 (Vì... nên...)",
                    level: "Sơ cấp 2",
                    explanation: "Chỉ nguyên nhân - kết quả tự nhiên. Không dùng với câu mệnh lệnh hoặc thỉnh dụ.",
                    formula: "Gốc tính từ/động từ + 아서/어서",
                    examples: [
                        ("비가 와서 집에 있었어요.", "Vì trời mưa nên tôi đã ở nhà."),
                        ("배가 고파서 밥을 먹었어요.", "Vì đói bụng nên tôi đã ăn cơm.")
                    ]
                )
            ]
        ),
        LessonItem(
            level: "Trung cấp",
            unitNumber: 1,
            title: "Bài 1 (TC): Cuộc sống & Văn hóa",
            koreanTitle: "제1과: 생활과 문화",
            objective: "Thảo luận về thói quen sinh hoạt, công việc và giao tiếp công sở.",
            dialogue: [
                DialogueLine(speaker: "Trưởng phòng", korean: "한국 회사 생활에 많이 익숙해졌어요?", romanization: "Hanguk hoesa saenghware mani iksukhaejyeosseoyo?", vietnamese: "Bạn đã quen nhiều với cuộc sống công ty Hàn Quốc chưa?"),
                DialogueLine(speaker: "Nhân viên", korean: "네, 동료들이 잘 도와준 덕분에 빨리 적응했어요.", romanization: "Ne, dongnyodeuri jal dowajun deokbune ppalli jeogeunghaesseoyo.", vietnamese: "Vâng, nhờ các đồng nghiệp giúp đỡ tận tình nên tôi đã thích nghi nhanh ạ.")
            ],
            keyVocab: [
                VocabWord(category: "Công sở", korean: "적응하다", hanViet: "Thích ứng", vietnamese: "Thích nghi", exampleKo: "새로운 환경에 적응하다.", exampleVi: "Thích nghi với môi trường mới."),
                VocabWord(category: "Công sở", korean: "동료", hanViet: "Đồng liêu", vietnamese: "Đồng nghiệp", exampleKo: "회사 동료와 점심을 먹어요.", exampleVi: "Ăn trưa cùng đồng nghiệp công ty.")
            ],
            grammarPoints: [
                GrammarPoint(
                    title: "V + (으)ㄴ 덕분에 (Nhờ vào...)",
                    level: "Trung cấp",
                    explanation: "Biểu thị nguyên nhân tích cực mang lại kết quả tốt đẹp.",
                    formula: "Động từ + (으)ㄴ 덕분에 | Danh từ + 덕분에",
                    examples: [
                        ("선생님 덕분에 한국어를 잘하게 되었어요.", "Nhờ có cô giáo mà tôi đã giỏi tiếng Hàn.")
                    ]
                )
            ]
        )
    ]

    static let allVocabulary: [VocabWord] = [
        // Gia đình
        VocabWord(category: "Gia đình", korean: "부모님", hanViet: "Phụ mẫu", vietnamese: "Bố mẹ", exampleKo: "부모님을 사랑해요.", exampleVi: "Tôi yêu bố mẹ."),
        VocabWord(category: "Gia đình", korean: "오빠 / 형", hanViet: "", vietnamese: "Anh trai (nữ gọi / nam gọi)", exampleKo: "우리 오빠는 의사예요.", exampleVi: "Anh trai tôi là bác sĩ."),
        VocabWord(category: "Gia đình", korean: "언니 / 누나", hanViet: "", vietnamese: "Chị gái (nữ gọi / nam gọi)", exampleKo: "언니와 같이 쇼핑해요.", exampleVi: "Tôi đi mua sắm cùng chị gái."),
        VocabWord(category: "Gia đình", korean: "동생", hanViet: "Đồng sinh", vietnamese: "Em (trai/gái)", exampleKo: "제 동생은 중학생이에요.", exampleVi: "Em tôi là học sinh cấp 2."),
        // Trường học
        VocabWord(category: "Trường học", korean: "교실", hanViet: "Giáo thất", vietnamese: "Phòng học", exampleKo: "교실에 학생이 많아요.", exampleVi: "Trong phòng học có nhiều học sinh."),
        VocabWord(category: "Trường học", korean: "숙제", hanViet: "Túc đề", vietnamese: "Bài tập về nhà", exampleKo: "오늘 숙제가 어려워요.", exampleVi: "Bài tập về nhà hôm nay khó."),
        VocabWord(category: "Trường học", korean: "시험", hanViet: "Thí nghiệm", vietnamese: "Kỳ thi, bài kiểm tra", exampleKo: "다음 주에 한국어 시험이 있어요.", exampleVi: "Tuần sau có bài kiểm tra tiếng Hàn."),
        // Ẩm thực
        VocabWord(category: "Ẩm thực", korean: "불고기", hanViet: "", vietnamese: "Thịt bò nướng Bulgogi", exampleKo: "불고기가 정말 맛있어요.", exampleVi: "Món Bulgogi thực sự rất ngon."),
        VocabWord(category: "Ẩm thực", korean: "김치찌개", hanViet: "", vietnamese: "Canh kim chi", exampleKo: "김치찌개는 조금 매워요.", exampleVi: "Canh kim chi hơi cay một chút."),
        VocabWord(category: "Ẩm thực", korean: "아이스 아메리카노", hanViet: "", vietnamese: "Cà phê Americano đá", exampleKo: "아이스 아메리카노 한 잔 주세요.", exampleVi: "Cho tôi một ly Americano đá."),
        // Mua sắm
        VocabWord(category: "Mua sắm", korean: "깎아 주세요", hanViet: "", vietnamese: "Hãy giảm giá cho tôi", exampleKo: "조금만 깎아 주세요.", exampleVi: "Giảm giá cho tôi một chút đi ạ."),
        VocabWord(category: "Mua sắm", korean: "영수증", hanViet: "Lĩnh thu chứng", vietnamese: "Hóa đơn", exampleKo: "영수증 필요하세요?", exampleVi: "Quý khách có cần hóa đơn không ạ?"),
        // Du lịch
        VocabWord(category: "Du lịch", korean: "지하철역", hanViet: "Địa hạ thiết dịch", vietnamese: "Ga tàu điện ngầm", exampleKo: "지하철역이 어디에 있어요?", exampleVi: "Ga tàu điện ngầm ở đâu vậy ạ?"),
        VocabWord(category: "Du lịch", korean: "공항", hanViet: "Không cảng", vietnamese: "Sân bay", exampleKo: "인천 공항으로 가 주세요.", exampleVi: "Làm ơn cho tôi đến sân bay Incheon."),
        // Công sở
        VocabWord(category: "Công sở", korean: "회의", hanViet: "Hội nghị", vietnamese: "Cuộc họp", exampleKo: "오후 2시에 회의가 시작돼요.", exampleVi: "Cuộc họp bắt đầu lúc 2 giờ chiều."),
        VocabWord(category: "Công sở", korean: "출근하다", hanViet: "Xuất cần", vietnamese: "Đi làm", exampleKo: "아침 8시에 출근해요.", exampleVi: "Tôi đi làm lúc 8 giờ sáng.")
    ]
}
