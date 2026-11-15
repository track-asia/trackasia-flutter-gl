import Foundation

let cases: [(String, String?, String, String, Int?, String)] = [
    ("turn", "left", "Nam Kỳ Khởi Nghĩa", "vi", nil, "Rẽ trái theo đường Nam Kỳ Khởi Nghĩa"),
    ("continue", "straight", "", "vi", nil, "Đi thẳng"),
    ("arrive", "right", "Test", "vi", nil, "Đến điểm dừng"),
    ("roundabout", "right", "", "vi", 2, "Vào vòng xuyến, ra lối thứ 2"),
    ("turn", "right", "Main Street", "en", nil, "Turn right onto Main Street"),
    ("turn", nil, "", "vi", nil, "Tiếp tục di chuyển"),
    ("exit roundabout", "right", "", "vi", nil, "Ra khỏi vòng xuyến"),
    ("turn", "slight left", "", "vi-VN", nil, "Chếch trái"),
    ("turn", "uturn", "", "en", nil, "Make a U-turn"),
    ("on ramp", "right", "", "vi", nil, "Đi vào đường nhánh")
]

for (type, modifier, road, language, exit, expected) in cases {
    let actual = navigationInstruction(type: type, modifier: modifier, road: road, language: language, exit: exit)
    precondition(actual == expected, "Expected \(expected), got \(actual)")
}
print("Swift formatter: 10 cases passed")
