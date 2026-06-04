import SwiftUI

struct SearchView: View {

    @StateObject private var viewModel = SearchViewModel()
    @FocusState private var isSearchFocused: Bool

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                // MARK: Search Bar
                HStack(spacing: 8) {

                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)

                    TextField(
                        "How can I help you?",
                        text: $viewModel.query
                    )
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($isSearchFocused)

                    if !viewModel.query.isEmpty {

                        Button {
                            viewModel.clear()
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(12)
                .background(
                    .thinMaterial,
                    in: RoundedRectangle(cornerRadius: 12)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.secondary.opacity(0.15))
                )

                // MARK: Search Results
                if !viewModel.query.isEmpty {

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Search Results")
                            .font(.headline)

                        if viewModel.filteredResults.isEmpty {

                            ContentUnavailableView(
                                "No Results",
                                systemImage: "magnifyingglass",
                                description: Text("Try another keyword")
                            )

                        } else {

                            ForEach(viewModel.filteredResults) { item in

                                NavigationLink {
                                    destinationView(for: item.destination)
                                } label: {

                                    SearchSuggestionRow(
                                        title: item.title,
                                        icon: item.icon
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }

                // MARK: Quick Actions
                else {

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Quick Actions")
                            .font(.headline)

                        ForEach(viewModel.quickActions) { item in

                            NavigationLink {
                                destinationView(for: item.destination)
                            } label: {

                                FeatureRow(
                                    title: item.title,
                                    icon: item.icon
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.large)
    }

    @ViewBuilder
    private func destinationView(
        for destination: DestinationType
    ) -> some View {

        switch destination {

        case .applyWFH:
            ApplyWfHView()

        case .holidayCalendar:
            HolidayCalendarView()

        case .applyLeave:
            ApplyLeaveView()

        case .raiseTicket:
            RaiseTicketView()

        case .manageWFH:
            ManageWfHView()

        case .manageLeave:
            ManageLeaveView()

        case .ticketHistory:
            TicketHistoryView()
        }
    }
}

// MARK: - Quick Action Card

struct FeatureRow: View {

    let title: String
    let icon: String

    var body: some View {

        HStack(spacing: 16) {

            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(
                    Color(red: 0.44, green: 0.15, blue: 0.63)
                )
                .frame(width: 44, height: 44)
                .background(
                    Color(red: 0.44, green: 0.15, blue: 0.63)
                        .opacity(0.12)
                )
                .clipShape(
                    RoundedRectangle(cornerRadius: 10)
                )
            Text(title)
                .font(.body)
                .fontWeight(.medium)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

// MARK: - Search Result Row

struct SearchSuggestionRow: View {

    let title: String
    let icon: String

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: icon)
                .foregroundStyle(.tint)

            Text(title)

            Spacer()

            Image(systemName: "arrow.up.left")
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 8)

        Divider()
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
}
