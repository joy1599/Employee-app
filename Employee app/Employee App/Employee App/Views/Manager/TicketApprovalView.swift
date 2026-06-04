import SwiftUI

struct TicketApprovalView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Ticket Approval")
                .font(.largeTitle)
                .bold()
            Text("Review and approve support tickets raised by your team.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Ticket Approval")
    }
}

#Preview {
    NavigationStack { TicketApprovalView() }
}
