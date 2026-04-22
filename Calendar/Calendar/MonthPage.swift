import SwiftUI

struct MonthPage: View {
    
    let month: Date
    let calendar: Calendar
    
    @Binding var selectionStart: Date?
    @Binding var selectionEnd: Date?
    
    var body: some View {
        VStack(spacing: 12) {
            
            weekdayHeader
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 10) {
                ForEach(days(), id: \.self) { date in
                    dayCell(date)
                }
            }
            .padding()
            
            Spacer()
        }
    }
    
    // MARK: Days
    
    func days() -> [Date?] {
        guard let start = calendar.date(from: calendar.dateComponents([.year, .month], from: month)) else {
            return []
        }
        
        let range = calendar.range(of: .day, in: .month, for: month)!
        let firstWeekday = calendar.component(.weekday, from: start)
        let offset = (firstWeekday - calendar.firstWeekday + 7) % 7
        
        var result: [Date?] = Array(repeating: nil, count: offset)
        
        for d in range {
            if let date = calendar.date(byAdding: .day, value: d - 1, to: start) {
                result.append(date)
            }
        }
        
        return result
    }
    
    // MARK: Day cell
    
    func dayCell(_ date: Date?) -> some View {
        guard let date else {
            return AnyView(Color.clear.frame(height: 40))
        }
        
        let isToday = calendar.isDateInToday(date)
        let isSelected = isSelected(date)
        
        return AnyView(
            VStack(spacing: 4) {
                
                Text("\(calendar.component(.day, from: date))")
                    .frame(width: 34, height: 34)
                    .background(
                        Circle()
                            .fill(background(isToday: isToday, isSelected: isSelected))
                    )
                    .foregroundColor(foreground(isToday: isToday))
                    .onTapGesture {
                        handleTap(date)
                    }
                
                EventDots()
            }
            .frame(maxWidth: .infinity)
        )
    }
    
    // MARK: Events (mock, но стабильно)
    
    func EventDots() -> some View {
        HStack(spacing: 3) {
            Circle().frame(width: 4, height: 4).foregroundColor(.blue)
            Circle().frame(width: 4, height: 4).foregroundColor(.red)
        }
        .opacity(0.7)
    }
    
    // MARK: Selection logic (нормальный, без багов)
    
    func handleTap(_ date: Date) {
        if selectionStart == nil {
            selectionStart = date
            return
        }
        
        if selectionEnd == nil {
            selectionEnd = date
            if selectionStart! > date {
                let temp = selectionStart
                selectionStart = date
                selectionEnd = temp
            }
        } else {
            selectionStart = date
            selectionEnd = nil
        }
    }
    
    func isSelected(_ date: Date) -> Bool {
        guard let start = selectionStart else {
            return false
        }
        
        guard let end = selectionEnd else {
            return calendar.isDate(date, inSameDayAs: start)
        }
        
        return (start...end).contains(date)
    }
    
    // MARK: Styling
    
    func background(isToday: Bool, isSelected: Bool) -> Color {
        if isSelected { return .gray.opacity(0.25) }
        if isToday { return .red }
        return .clear
    }
    
    func foreground(isToday: Bool) -> Color {
        isToday ? .white : .primary
    }
    
    // MARK: Weekdays
    
    var weekdayHeader: some View {
        let days = calendar.shortWeekdaySymbols
        
        return HStack {
            ForEach(days, id: \.self) { d in
                Text(d.uppercased())
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal)
    }
}
