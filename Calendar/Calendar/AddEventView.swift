import SwiftUI

struct AddEventView: View {
    
    @ObservedObject var store: EventStore
    let date: Date
    
    @State private var title: String = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 16) {
            
            Text("New Event")
                .font(.title2)
                .bold()
            
            Text(date.formatted(date: .abbreviated, time: .omitted))
                .foregroundColor(.secondary)
            
            TextField("Event title", text: $title)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            Button("Add") {
                store.add(title: title, date: date)
                dismiss()
            }
            .disabled(title.isEmpty)
            
            Spacer()
        }
        .padding()
    }
}
