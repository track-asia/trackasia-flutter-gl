package com.trackasia.trackasiagl

internal fun navigationInstruction(type: String, modifier: String?, road: String, language: String, exit: Int? = null): String {
    val vietnamese = language.startsWith("vi", ignoreCase = true)
    val normalizedType = type.lowercase().replace('_', ' ')
    val normalizedModifier = modifier?.lowercase()?.replace('_', ' ')
    val direction = when (normalizedModifier) {
        "left" -> if (vietnamese) "Rẽ trái" else "Turn left"
        "right" -> if (vietnamese) "Rẽ phải" else "Turn right"
        "slight left" -> if (vietnamese) "Chếch trái" else "Bear left"
        "slight right" -> if (vietnamese) "Chếch phải" else "Bear right"
        "sharp left" -> if (vietnamese) "Rẽ ngoặt trái" else "Turn sharp left"
        "sharp right" -> if (vietnamese) "Rẽ ngoặt phải" else "Turn sharp right"
        "uturn" -> if (vietnamese) "Quay đầu" else "Make a U-turn"
        "straight" -> if (vietnamese) "Đi thẳng" else "Continue straight"
        else -> if (vietnamese) "Tiếp tục di chuyển" else "Continue"
    }
    val action = when (normalizedType) {
        "depart" -> if (vietnamese) "Bắt đầu đi" else "Depart"
        "arrive" -> if (vietnamese) "Đến điểm dừng" else "Arrive at the stop"
        "roundabout", "rotary" -> if (vietnamese) {
            if (exit != null) "Vào vòng xuyến, ra lối thứ $exit" else "Vào vòng xuyến"
        } else {
            if (exit != null) "Enter the roundabout, take exit $exit" else "Enter the roundabout"
        }
        "exit roundabout", "exit rotary" -> if (vietnamese) "Ra khỏi vòng xuyến" else "Exit the roundabout"
        "merge" -> if (vietnamese) "Nhập làn" else "Merge"
        "on ramp" -> if (vietnamese) "Đi vào đường nhánh" else "Take the ramp"
        "off ramp" -> if (vietnamese) "Đi ra đường nhánh" else "Take the exit"
        else -> direction
    }
    if (road.isBlank() || normalizedType == "arrive") return action
    return "$action${if (vietnamese) " theo đường " else " onto "}$road"
}
