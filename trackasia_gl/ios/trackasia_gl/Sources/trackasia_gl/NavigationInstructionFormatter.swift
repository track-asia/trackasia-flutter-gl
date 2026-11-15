import Foundation

func navigationInstruction(type: String, modifier: String?, road: String, language: String, exit: Int? = nil) -> String {
    let vietnamese = language.lowercased().hasPrefix("vi")
    let direction: String
    switch modifier {
    case "left": direction = vietnamese ? "Rẽ trái" : "Turn left"
    case "right": direction = vietnamese ? "Rẽ phải" : "Turn right"
    case "slight left": direction = vietnamese ? "Chếch trái" : "Bear left"
    case "slight right": direction = vietnamese ? "Chếch phải" : "Bear right"
    case "sharp left": direction = vietnamese ? "Rẽ ngoặt trái" : "Turn sharp left"
    case "sharp right": direction = vietnamese ? "Rẽ ngoặt phải" : "Turn sharp right"
    case "uturn": direction = vietnamese ? "Quay đầu" : "Make a U-turn"
    case "straight": direction = vietnamese ? "Đi thẳng" : "Continue straight"
    default: direction = vietnamese ? "Tiếp tục di chuyển" : "Continue"
    }
    let action: String
    switch type {
    case "depart": action = vietnamese ? "Bắt đầu đi" : "Depart"
    case "arrive": action = vietnamese ? "Đến điểm dừng" : "Arrive at the stop"
    case "roundabout", "rotary":
        if let exit = exit {
            action = vietnamese ? "Vào vòng xuyến, ra lối thứ \(exit)" : "Enter the roundabout, take exit \(exit)"
        } else {
            action = vietnamese ? "Vào vòng xuyến" : "Enter the roundabout"
        }
    case "exit roundabout", "exit rotary": action = vietnamese ? "Ra khỏi vòng xuyến" : "Exit the roundabout"
    case "merge": action = vietnamese ? "Nhập làn" : "Merge"
    case "on ramp": action = vietnamese ? "Đi vào đường nhánh" : "Take the ramp"
    case "off ramp": action = vietnamese ? "Đi ra đường nhánh" : "Take the exit"
    default: action = direction
    }
    if road.isEmpty || type == "arrive" { return action }
    return action + (vietnamese ? " theo đường " : " onto ") + road
}
