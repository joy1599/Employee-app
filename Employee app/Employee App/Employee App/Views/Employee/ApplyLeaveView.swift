import SwiftUI

struct ApplyLeaveView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Apply Leave")
                .font(.largeTitle)
                .bold()
            Text("Apply for leave from this screen.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Apply Leave")
    }
}

#Preview {
    NavigationStack { ApplyLeaveView() }
}
