import Foundation
import Combine

struct Event: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let date: Date
}

final class EventStore: ObservableObject {
    
    @Published var events: [Event] = []
    
    func add(title: String, date: Date) {
        events.append(Event(title: title, date: date))
    }
    
    func events(for date: Date, calendar: Calendar) -> [Event] {
        events.filter { calendar.isDate($0.date, inSameDayAs: date) }
    }
}
