import Foundation

struct CalendarEngine {
    
    var calendar: Calendar = {
        var cal = Calendar.current
        cal.firstWeekday = 2
        return cal
    }()
    
    func startOfMonth(_ date: Date) -> Date {
        calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
    }
    
    func monthDays(for date: Date) -> [Date?] {
        let start = startOfMonth(date)
        let range = calendar.range(of: .day, in: .month, for: date)!
        
        let firstWeekday = calendar.component(.weekday, from: start)
        let offset = (firstWeekday - calendar.firstWeekday + 7) % 7
        
        var result: [Date?] = Array(repeating: nil, count: offset)
        
        for d in range {
            if let day = calendar.date(byAdding: .day, value: d - 1, to: start) {
                result.append(day)
            }
        }
        
        return result
    }
    
    func isToday(_ date: Date) -> Bool {
        calendar.isDateInToday(date)
    }
}
