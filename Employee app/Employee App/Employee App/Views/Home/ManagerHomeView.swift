import SwiftUI

struct ManagerHomeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 16) {
                
                // Welcome Card
                VStack(alignment: .leading, spacing: 8) {
                    Text("Welcome to Manager Portal")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.black)
                    
                    Text("Review approvals and manage employee requests")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black.opacity(0.8))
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
                
                // Holiday Calendar
                NavigationLink(destination: HolidayCalendarView()) {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "calendar")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Holiday Calendar")
                                .font(.headline)
                            
                            Text("View company holidays and events")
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
                
                // Leave Approval
                NavigationLink(destination: LeaveApprovalView()) {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "checkmark.circle")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Leave Approval")
                                .font(.headline)
                            
                            Text("Review and approve leave requests")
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
                
                // WfH Approval
                NavigationLink(destination: WFHApprovalView()) {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "house.fill")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("WfH Approval")
                                .font(.headline)
                            
                            Text("Approve work from home requests")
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
                
                // Ticket Approval
                NavigationLink(destination: TicketApprovalView()) {
                    HStack(spacing: 16) {
                        
                        Image(systemName: "ticket")
                            .font(.title2)
                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Ticket Approval")
                                .font(.headline)
                            
                            Text("Review and manage employee tickets")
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
            ManagerHomeView()
                .padding(.top, 8)
        }
    }
    .preferredColorScheme(.dark)
}

