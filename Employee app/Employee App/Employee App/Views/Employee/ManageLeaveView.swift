import SwiftUI

struct ManageLeaveView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Manage Leave")
                .font(.largeTitle)
                .bold()
            Text("View and manage your leave requests here.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Manage Leave")
    }
}

#Preview {
    NavigationStack { ManageLeaveView() }
}
