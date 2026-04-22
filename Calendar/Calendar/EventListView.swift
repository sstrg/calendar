import SwiftUI

struct EventListView: View {
    
    let date: Date
    @ObservedObject var store: EventStore
    let calendar: Calendar
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text(title)
                .font(.title2)
                .bold()
            
            if events.isEmpty {
                Text("No events")
                    .foregroundColor(.secondary)
                    .padding(.top, 20)
                
                Spacer()
            } else {
                List(events) { event in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(event.title)
                            .font(.body)
                        
                        Text(timeString(event.date))
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
    }
    
    // MARK: Data
    
    var events: [Event] {
        store.events(for: date, calendar: calendar)
    }
    
    var title: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateStyle = .full
        return f.string(from: date)
    }
    
    func timeString(_ date: Date) -> String {
        let f = DateFormatter()
        f.timeStyle = .short
        return f.string(from: date)
    }
}
