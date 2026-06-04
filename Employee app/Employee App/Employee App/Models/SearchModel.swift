import Foundation

struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let destination: DestinationType
}

enum DestinationType {
    case applyWFH
    case holidayCalendar
    case applyLeave
    case raiseTicket

    case manageWFH
    case manageLeave
    case ticketHistory
    }

struct SearchItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let destination: DestinationType
}
