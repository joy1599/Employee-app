import Foundation
import Combine

final class SearchViewModel: ObservableObject {

    @Published var query = ""

    let quickActions: [SearchItem] = [
        SearchItem(
            title: "Apply WFH",
            icon: "house",
            destination: .applyWFH
        ),
        SearchItem(
            title: "Holiday Calendar",
            icon: "calendar",
            destination: .holidayCalendar
        ),
        SearchItem(
            title: "Apply Leave",
            icon: "calendar.badge.plus",
            destination: .applyLeave
        ),
        SearchItem(
            title: "Raise Ticket",
            icon: "ticket",
            destination: .raiseTicket
        )
    ]

    let searchableItems: [SearchItem] = [
        SearchItem(
            title: "Apply WFH",
            icon: "house",
            destination: .applyWFH
        ),
        SearchItem(
            title: "Manage WFH",
            icon: "person.2",
            destination: .manageWFH
        ),
        SearchItem(
            title: "Holiday Calendar",
            icon: "calendar",
            destination: .holidayCalendar
        ),
        SearchItem(
            title: "Apply Leave",
            icon: "calendar.badge.plus",
            destination: .applyLeave
        ),
        SearchItem(
            title: "Manage Leave",
            icon: "calendar",
            destination: .manageLeave
        ),
        SearchItem(
            title: "Raise Ticket",
            icon: "ticket",
            destination: .raiseTicket
        ),
        SearchItem(
            title: "Ticket History",
            icon: "clock.arrow.circlepath",
            destination: .ticketHistory
        )
    ]

    var filteredResults: [SearchItem] {

        guard !query.isEmpty else {
            return []
        }

        return searchableItems.filter {
            $0.title.localizedCaseInsensitiveContains(query)
        }
    }

    func clear() {
        query = ""
    }
}
