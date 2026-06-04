# Employee App - MVVM Architecture

A comprehensive iOS application built with SwiftUI using the MVVM (Model-View-ViewModel) architecture pattern. This app is a replica of Infyme employee management system.

## Project Structure

```
Employee App/
├── Models/                          # Data models
│   ├── User.swift                  # User model with roles (Employee, Manager, Admin)
│   ├── LeaveRequest.swift          # Leave request model
│   ├── WfHRequest.swift            # Work from home request model
│   ├── Ticket.swift                # Ticket/Issue model
│   └── Notification.swift          # Notification and Holiday models
│
├── ViewModels/                      # Business logic
│   ├── AuthViewModel.swift         # Authentication logic
│   ├── HomeViewModel.swift         # Dashboard/Home logic
│   ├── LeaveViewModel.swift        # Leave management logic
│   ├── WfHViewModel.swift          # Work from home logic
│   ├── TicketViewModel.swift       # Ticket management logic
│   ├── ManagerViewModel.swift      # Manager approvals logic
│   ├── NotificationViewModel.swift # Notifications logic
│   ├── SearchViewModel.swift       # Search functionality
│   └── SettingsViewModel.swift     # Settings logic
│
├── Views/                           # UI Layer
│   ├── Auth/
│   │   └── AuthView.swift          # Login/Signup screen
│   │
│   ├── Home/
│   │   ├── HomeView.swift          # Main navigation hub
│   │   └── DashboardView.swift     # Dashboard/stats
│   │
│   ├── Employee/
│   │   ├── LeaveManagementTabView.swift      # Leave management
│   │   ├── WfHManagementTabView.swift        # WfH management
│   │   └── TicketManagementTabView.swift     # Ticket management
│   │
│   ├── Manager/
│   │   └── ManagerDashboardView.swift        # Manager approvals
│   │
│   └── Common/
│       └── HolidayCalendarView.swift         # Holiday calendar
│
├── Services/                        # API & Data layer
│   ├── AuthService.swift           # Authentication service
│   ├── APIService.swift            # Generic API client
│   └── DataService.swift           # Data management service
│
└── Utilities/
    └── Extensions.swift            # Helper extensions
```

## Key Features

### 1. **Authentication**
- Login and Signup functionality
- JWT token-based authentication
- Persistent credential storage
- User role support (Employee, Manager, Admin)

### 2. **Employee Features**
- **Leave Management**: Apply for leaves, view status, track approvals
- **Work from Home (WfH)**: Request WfH days, manage schedule
- **Ticket Management**: Raise support tickets, track resolution
- **Search**: Search across all requests and team members

### 3. **Manager Features**
- Approve/Reject leave requests
- Approve/Reject WfH requests
- View and resolve support tickets
- Team member management
- View team member details

### 4. **Common Features**
- Dashboard with statistics
- Notifications system
- Holiday calendar
- Settings and preferences
- User profile management

## MVVM Architecture

### Model Layer
- Defines data structures using `Codable` protocol
- Enum types for status, priorities, and categories
- Independent of UI and business logic

### ViewModel Layer
- Contains business logic
- Manages state using `@Published` properties
- Handles data fetching and transformations
- Communicates with Services

### View Layer
- SwiftUI components
- Observes ViewModel using `@ObservedObject`
- Pure UI representation
- No business logic

### Service Layer
- `AuthService`: Handles authentication
- `APIService`: Manages HTTP requests
- `DataService`: Manages data operations and caching

## Authentication Flow

```
1. User enters credentials (Email & Password)
2. AuthService.login() validates and authenticates
3. On success:
   - User object is stored
   - JWT tokens are cached in UserDefaults
   - isAuthenticated flag is set to true
4. App navigates from AuthView to HomeView
5. On logout, credentials are cleared
```

## Data Flow Example (Leave Request)

```
View (LeaveManagementTabView)
  ↓
ViewModel (LeaveViewModel)
  ├─ Validates input
  ├─ Calls Service methods
  └─ Updates @Published properties
  ↓
Service (DataService)
  ├─ Makes API calls (via APIService)
  ├─ Parses responses
  └─ Returns data to ViewModel
  ↓
View observes and updates automatically
```

## Getting Started

### Prerequisites
- Xcode 14.0+
- iOS 16.0+
- Swift 5.7+

### Installation

1. Clone the repository
2. Open `Employee App.xcodeproj` in Xcode
3. Select a simulator or device
4. Press Cmd+R to run

### Configuration

To connect to a real API server, update the `baseURL` in `APIService.swift`:

```swift
private let baseURL = "https://your-api-server.com"
```

## User Roles

### Employee
- Can apply for leaves and WfH
- Can raise support tickets
- View personal statistics
- Receive notifications

### Manager
- Approve/Reject employee leaves
- Approve/Reject WfH requests
- Resolve support tickets
- View team members
- Access team analytics

### Admin
- Full system access
- User management
- System configuration

## Mock Data

The app comes with mock data to demonstrate functionality without a backend server. To switch to real API calls:

1. Replace mock API calls in Services with real endpoint calls
2. Update Model structures to match your API responses
3. Adjust error handling as needed

## Future Enhancements

- [ ] Biometric authentication
- [ ] Offline data synchronization
- [ ] Advanced analytics and reporting
- [ ] File upload for tickets
- [ ] Email notifications
- [ ] Push notifications
- [ ] Dark mode support
- [ ] Localization (Multi-language support)
- [ ] Performance optimization

## Testing

The project structure is designed for easy unit and integration testing:

```swift
// Example ViewModel Test
class LeaveViewModelTests: XCTestCase {
    var viewModel: LeaveViewModel!
    
    override func setUp() {
        super.setUp()
        viewModel = LeaveViewModel(dataService: MockDataService(), authService: MockAuthService())
    }
    
    func testApplyLeave() async {
        let result = await viewModel.applyLeave()
        XCTAssertTrue(result)
    }
}
```

## Code Style Guidelines

- Follow Swift naming conventions
- Use access control appropriately
- Document complex logic with comments
- Keep Views focused on UI
- Keep ViewModels focused on logic
- Keep Models as pure data structures

## License

This project is provided as-is for educational purposes.

## Support

For questions or issues, please refer to the inline code documentation or create an issue in the repository.
