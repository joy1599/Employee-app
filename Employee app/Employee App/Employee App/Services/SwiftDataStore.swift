import Foundation
import SwiftData
import Combine

@MainActor
final class SwiftDataStore: ObservableObject {
    static let shared = SwiftDataStore()

    let container: ModelContainer

    private init() {
        let schema = Schema([DevUser.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        self.container = try! ModelContainer(for: schema, configurations: [config])
        seedIfNeeded()
    }

    private func seedIfNeeded() {
        let context = container.mainContext
        let fetch = FetchDescriptor<DevUser>()
        if let count = try? context.fetchCount(fetch), count == 0 {
            let manager = DevUser(fullName: "Manager", email: "m@example.com", role: "manager")
            let employee = DevUser(fullName: "Employee", email: "e@example.com", role: "employee")
            context.insert(manager)
            context.insert(employee)
            try? context.save()
            _ = CredentialsStore.savePassword("O12345", for: "m@example.com")
            _ = CredentialsStore.savePassword("E12345", for: "e@example.com")
        }
    }

    func user(for email: String) -> DevUser? {
        let context = container.mainContext
        let normalizedEmail = email.lowercased()
        var desc = FetchDescriptor<DevUser>(predicate: #Predicate { $0.email == normalizedEmail })
        desc.fetchLimit = 1
        return try? context.fetch(desc).first
    }

    func upsertUser(fullName: String, email: String, role: String, signupDate: Date = .now) {
        let context = container.mainContext
        if let existing = user(for: email) {
            existing.fullName = fullName
            existing.role = role
            existing.signupDate = signupDate
        } else {
            context.insert(DevUser(fullName: fullName, email: email, role: role, signupDate: signupDate))
        }
        try? context.save()
    }

    func allUsers() -> [DevUser] {
        let context = container.mainContext
        let desc = FetchDescriptor<DevUser>(sortBy: [SortDescriptor(\DevUser.email)])
        return (try? context.fetch(desc)) ?? []
    }
}

