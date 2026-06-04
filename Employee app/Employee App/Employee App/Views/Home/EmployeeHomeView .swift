import SwiftUI

struct EmployeeHomeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 16) {
            // Top welcome card
            VStack(alignment: .leading, spacing: 8) {
                Text("Welcome to Employee Portal")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.black)
                Text("Manage your request and task easily")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.black.opacity(0.9))
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.75, green: 0.60, blue: 0.90),
                        Color(red: 0.44, green: 0.15, blue: 0.63)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(14)
            
            //            Text("Employee Functions")
            //                .font(.system(size: 20, weight: .semibold))
            //                .padding(.horizontal, 2)
            //                .foregroundColor(.white)
            
            //VStack(spacing: 12) {
                
                // Holiday Calendar
                NavigationLink(destination: HolidayCalendarView()) {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "calendar")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Holiday Calendar")
                                .font(.headline)
                            
                            Text("View company holidays and upcoming events")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(12)
                }
                
                // WfH
                Menu {
                    NavigationLink(destination: ApplyWfHView()) {
                        Label("Apply WfH", systemImage: "square.and.pencil")
                    }
                    
                    NavigationLink(destination: ManageWfHView()) {
                        Label("Manage WfH", systemImage: "slider.horizontal.3")
                    }
                } label: {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "house")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Work From Home")
                                .font(.headline)
                            
                            Text("Apply and manage WfH requests")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(12)
                }
                
                // Leave
                Menu {
                    NavigationLink(destination: ApplyLeaveView()) {
                        Label("Apply Leave", systemImage: "calendar.badge.plus")
                    }
                    
                    NavigationLink(destination: ManageLeaveView()) {
                        Label("Manage Leave", systemImage: "calendar")
                    }
                } label: {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "calendar.badge.plus")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Leave")
                                .font(.headline)
                            
                            Text("Apply leave and track approvals")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(12)
                }
                
                // Ticket
                Menu {
                    NavigationLink(destination: RaiseTicketView()) {
                        Label("Raise Ticket", systemImage: "ticket")
                    }
                    
                    NavigationLink(destination: TicketHistoryView()) {
                        Label("Ticket History", systemImage: "tray.full")
                    }
                } label: {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "ticket")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Support Tickets")
                                .font(.headline)
                            
                            Text("Raise and monitor support tickets")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(12)
                }
            }
            
        }
        .padding(.horizontal, 20)
    }
}
    #Preview("Employee Home – Preview") {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.purple, Color.cyan]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            NavigationStack {
                EmployeeHomeView()
                    .padding(.top, 8)
            }
        }
        .preferredColorScheme(.dark)
    }
    
    //#Preview("Plain (will look blank due to white text on white bg)") {
    //    EmployeeHomeView()
    //}
    

