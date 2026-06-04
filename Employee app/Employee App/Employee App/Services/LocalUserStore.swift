import Foundation
import Combine

struct LocalUserRecord: Codable, Equatable, Identifiable {
    var id: UUID
    var fullName: String
    var email: String
    var roleRaw: String
    var signupDate: Date

    init(id: UUID = UUID(), fullName: String, email: String, roleRaw: String, signupDate: Date = Date()) {
        self.id = id
        self.fullName = fullName
        self.email = email.lowercased()
        self.roleRaw = roleRaw
        self.signupDate = signupDate
    }
}

final class LocalUserStore: ObservableObject {
    static let shared = LocalUserStore()

    @Published private(set) var users: [LocalUserRecord] = []

    private let fileURL: URL = {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent("local_users.json")
    }()

    private init() {
        load()
        if users.isEmpty {
            seedMock()
        }
    }

    func user(for email: String) -> LocalUserRecord? {
        users.first { $0.email == email.lowercased() }
    }

    func upsert(_ record: LocalUserRecord) {
        if let idx = users.firstIndex(where: { $0.email == record.email }) {
            users[idx] = record
        } else {
            users.append(record)
        }
        save()
    }

    func all() -> [LocalUserRecord] { users }

    // MARK: - Persistence
    private func load() {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return }
        do {
            let data = try Data(contentsOf: fileURL)
            let decoded = try JSONDecoder().decode([LocalUserRecord].self, from: data)
            self.users = decoded
        } catch {
            print("LocalUserStore load error: \(error)")
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("LocalUserStore save error: \(error)")
        }
    }

    private func seedMock() {
        // Mock users you can easily edit
        let manager = LocalUserRecord(fullName: "Maya Manager", email: "m@example.com", roleRaw: "manager")
        let employee = LocalUserRecord(fullName: "Evan Employee", email: "e@example.com", roleRaw: "employee")
        users = [manager, employee]
        save()
    }
}
