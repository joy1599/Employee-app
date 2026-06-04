import SwiftUI

struct RaiseTicketView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Raise Ticket")
                .font(.largeTitle)
                .bold()
            Text("Create a new support ticket from here.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Raise Ticket")
    }
}

#Preview {
    NavigationStack { RaiseTicketView() }
}
