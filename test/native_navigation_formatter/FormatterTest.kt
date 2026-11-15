package com.trackasia.trackasiagl

fun main() {
    check(navigationInstruction("TURN", "LEFT", "Nam Kỳ Khởi Nghĩa", "vi") == "Rẽ trái theo đường Nam Kỳ Khởi Nghĩa")
    check(navigationInstruction("CONTINUE", "STRAIGHT", "", "vi") == "Đi thẳng")
    check(navigationInstruction("ARRIVE", "RIGHT", "Test", "vi") == "Đến điểm dừng")
    check(navigationInstruction("ROUNDABOUT", "RIGHT", "", "vi", 2) == "Vào vòng xuyến, ra lối thứ 2")
    check(navigationInstruction("TURN", "RIGHT", "Main Street", "en") == "Turn right onto Main Street")
    check(navigationInstruction("TURN", null, "", "vi") == "Tiếp tục di chuyển")
    check(navigationInstruction("EXIT_ROUNDABOUT", "RIGHT", "", "vi") == "Ra khỏi vòng xuyến")
    check(navigationInstruction("TURN", "SLIGHT_LEFT", "", "vi-VN") == "Chếch trái")
    check(navigationInstruction("TURN", "UTURN", "", "en") == "Make a U-turn")
    check(navigationInstruction("ON_RAMP", "RIGHT", "", "vi") == "Đi vào đường nhánh")
    println("Kotlin formatter: 10 cases passed")
}
