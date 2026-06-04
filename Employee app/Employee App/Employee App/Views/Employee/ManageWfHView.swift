import SwiftUI

struct ManageWfHView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Manage WfH")
                .font(.largeTitle)
                .bold()
            Text("This is where employees can view and manage their WfH requests.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Manage WfH")
    }
}

#Preview {
    NavigationStack { ManageWfHView() }
}
