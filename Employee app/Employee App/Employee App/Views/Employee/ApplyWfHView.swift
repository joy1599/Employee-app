import SwiftUI

struct ApplyWfHView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Apply WfH")
                .font(.largeTitle)
                .bold()
            Text("This is where employees can apply for Work from Home.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Apply WfH")
    }
}

#Preview {
    NavigationStack { ApplyWfHView() }
}
