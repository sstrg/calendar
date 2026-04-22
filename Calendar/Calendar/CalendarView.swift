import SwiftUI

struct CalendarView: View {
    
    @StateObject private var store = EventStore()
    private let engine = CalendarEngine()
    
    @State private var currentIndex: Int = 0
    @State private var showAddEvent = false
    @State private var selectedDate: Date?
    
    private let months: [Date] = {
        let cal = Calendar.current
        var result: [Date] = []
        
        var dateComponents = DateComponents()
        
        for year in 1000...3200 {
            for month in 1...12 {
                dateComponents.year = year
                dateComponents.month = month
                dateComponents.day = 1
                
                if let date = cal.date(from: dateComponents) {
                    result.append(date)
                }
            }
        }
        
        return result
    }()
    
    init() {
        let now = Date()
        let cal = Calendar.current
        
        let index = months.firstIndex {
            cal.isDate($0, equalTo: now, toGranularity: .month)
        } ?? 0
        
        _currentIndex = State(initialValue: index)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            header
            
            TabView(selection: $currentIndex) {
                ForEach(months.indices, id: \.self) { i in
                    MonthView(
                        month: months[i],
                        engine: engine,
                        store: store,
                        selectedDate: $selectedDate,
                        showAddEvent: $showAddEvent
                    )
                    .tag(i)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .sheet(isPresented: $showAddEvent) {
            if let date = selectedDate {
                AddEventView(store: store, date: date)
            }
        }
    }
    
    // MARK: Header
    
    var header: some View {
        Text(monthTitle(months[currentIndex]))
            .font(.system(size: 28, weight: .semibold))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
    }
    
    func monthTitle(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "LLLL yyyy"
        let raw = f.string(from: date)
        return raw.prefix(1).uppercased() + raw.dropFirst()
    }
}
