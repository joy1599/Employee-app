import SwiftUI

struct WFHApprovalView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("WfH Approval")
                .font(.largeTitle)
                .bold()
            Text("Review and approve Work-from-Home requests from your team.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("WfH Approval")
    }
}

#Preview {
    NavigationStack { WFHApprovalView() }
}
