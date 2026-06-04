import SwiftUI

struct TicketHistoryView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Manage Tickets")
                .font(.largeTitle)
                .bold()
            Text("View and manage your support tickets here.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Manage Tickets")
    }
}

#Preview {
    NavigationStack { TicketHistoryView() }
}
