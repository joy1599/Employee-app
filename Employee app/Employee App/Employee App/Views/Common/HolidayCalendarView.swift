import SwiftUI

struct HolidayCalendarView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Holiday Calendar new")
                .font(.largeTitle)
                .bold()
            Text("View upcoming holidays and company calendar here.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Holiday Calendar")
    }
}

#Preview {
    NavigationStack { HolidayCalendarView() }
}
