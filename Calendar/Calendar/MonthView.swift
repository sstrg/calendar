import SwiftUI

struct MonthView: View {
    
    let month: Date
    let engine: CalendarEngine
    @ObservedObject var store: EventStore
    
    @Binding var selectedDate: Date?
    @Binding var showAddEvent: Bool
    
    @State private var showEvents = false
    
    var body: some View {
        VStack(spacing: 12) {
            
            weekdayHeader
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7)) {
                ForEach(engine.monthDays(for: month), id: \.self) { date in
                    if let date {
                        day(date)
                    } else {
                        Color.clear.frame(height: 44)
                    }
                }
            }
            .padding()
            
            Spacer()
        }
        .sheet(isPresented: $showEvents) {
            if let date = selectedDate {
                EventListView(date: date, store: store, calendar: engine.calendar)
            }
        }
    }
    
    // MARK: Day
    
    func day(_ date: Date) -> some View {
        
        let isToday = engine.isToday(date)
        let events = store.events(for: date, calendar: engine.calendar)
        
        return VStack(spacing: 4) {
            
            Text("\(engine.calendar.component(.day, from: date))")
                .frame(width: 34, height: 34)
                .background(
                    Circle()
                        .fill(isToday ? Color.red : Color.clear)
                )
                .foregroundColor(isToday ? .white : .primary)
            
            HStack(spacing: 2) {
                ForEach(events.prefix(3), id: \.self) { _ in
                    Circle()
                        .frame(width: 4, height: 4)
                        .foregroundColor(.blue)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        
        // 📖 просмотр
        .onTapGesture {
            selectedDate = date
            showEvents = true
        }
        
        // ➕ добавление
        .onLongPressGesture {
            selectedDate = date
            showAddEvent = true
        }
    }
    
    // MARK: Weekdays
    
    var weekdayHeader: some View {
        let days = engine.calendar.shortWeekdaySymbols
        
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
