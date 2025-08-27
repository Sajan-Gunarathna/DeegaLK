<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.WeddingPlanner.model.Booking"%>
<%@ page import="com.WeddingPlanner.services.BookingService"%>
<%@ page import="java.util.List"%>
<%
    // Check if user is logged in and is a BUYER
    String userType = (String) session.getAttribute("userType");
    String username = (String) session.getAttribute("username");
    if (userType == null || !userType.equals("BUYER")) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get bookings for the current user
    BookingService bookingService = new BookingService();
    List<Booking> userBookings = bookingService.getBookingsByBuyer(username, application);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings | Forever Dreams</title>
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Montserrat:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Include your existing CSS variables and base styles */
        :root {
            --primary: #ff1493;      
            --secondary: #ff69b4;    
            --accent: #c71585;      
            --dark: #333333;         
            --light: #fff0f5;        
            --text: #4a4a4a;         
            --white: #ffffff;        
            --gray: #898989;
            --success: #7ec699;
            --warning: #ffd700;
            --danger: #ff8b8b;
            --shadow: rgba(255, 182, 193, 0.15);
            --gradient: linear-gradient(135deg, #ffb6c1, #ffd1dc);
            --border: #ffe4e8;
        }

        /* Add these new styles for the bookings page */
        .bookings-container {
            padding: 2rem;
        }

        .bookings-header {
            margin-bottom: 2rem;
            text-align: center;
        }

        .bookings-title {
            font-family: 'Great Vibes', cursive;
            font-size: 2.5rem;
            color: var(--accent);
            margin-bottom: 1rem;
        }

        .bookings-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
        }

        .booking-card {
            background: var(--white);
            border-radius: 20px;
            padding: 1.5rem;
            box-shadow: 0 5px 15px var(--shadow);
            transition: transform 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .booking-card:hover {
            transform: translateY(-5px);
        }

        .booking-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: var(--gradient);
        }

        .vendor-info {
            text-align: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--border);
        }

        .vendor-avatar {
            width: 80px;
            height: 80px;
            background: var(--gradient);
            border-radius: 50%;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            font-size: 2rem;
        }

        .vendor-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--accent);
            margin-bottom: 0.5rem;
        }

        .vendor-type {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .booking-details {
            margin-bottom: 1.5rem;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 0.5rem;
            padding: 0.5rem 0;
        }

        .detail-label {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .detail-value {
            color: var(--dark);
            font-weight: 500;
        }

        .services-list {
            margin: 1rem 0;
            padding: 0;
            list-style: none;
        }

        .service-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 0;
            color: var(--text);
        }

        .service-item i {
            color: var(--success);
        }

        .booking-actions {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .action-button {
            flex: 1;
            padding: 0.8rem;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }

        .view-details {
            background: var(--gradient);
            color: var(--white);
        }

        .cancel-booking {
            background: var(--danger);
            color: var(--white);
        }

        .action-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px var(--shadow);
        }

        .no-bookings {
            text-align: center;
            padding: 3rem;
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 5px 15px var(--shadow);
        }

        .no-bookings i {
            font-size: 3rem;
            color: var(--accent);
            margin-bottom: 1rem;
        }

        .no-bookings h3 {
            color: var(--accent);
            margin-bottom: 1rem;
        }

        .no-bookings p {
            color: var(--gray);
            margin-bottom: 1.5rem;
        }

        .browse-vendors-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.8rem 1.5rem;
            background: var(--gradient);
            color: var(--white);
            border: none;
            border-radius: 15px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .browse-vendors-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px var(--shadow);
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Include your existing sidebar here -->
        <aside class="sidebar">
            <!-- Your existing sidebar code -->
        </aside>

        <main class="main-content">
            <!-- Top Bar -->
            <div class="top-bar">
                <div class="datetime-display">
                    <i class="far fa-clock"></i>
                    <span>2025-05-21 08:50:57</span>
                </div>
                <div class="user-info">
                    <i class="fas fa-user"></i>
                    <span>Login ID: <%= username %></span>
                </div>
            </div>

            <!-- Bookings Content -->
            <div class="bookings-container">
                <div class="bookings-header">
                    <h1 class="bookings-title">My Wedding Vendors</h1>
                    <p>Manage your vendor bookings and stay organized for your special day</p>
                </div>

                <% if (userBookings.isEmpty()) { %>
                    <div class="no-bookings">
                        <i class="fas fa-calendar-plus"></i>
                        <h3>No Bookings Yet</h3>
                        <p>Start planning your dream wedding by booking amazing vendors!</p>
                        <a href="vendor-listings.jsp" class="browse-vendors-btn">
                            <i class="fas fa-search"></i>
                            Browse Vendors
                        </a>
                    </div>
                <% } else { %>
                    <div class="bookings-grid">
                        <% for (Booking booking : userBookings) { %>
                            <div class="booking-card">
                                <div class="vendor-info">
                                    <div class="vendor-avatar">
                                        <i class="<%= getVendorIcon(booking.getBusinessType()) %>"></i>
                                    </div>
                                    <h3 class="vendor-name"><%= booking.getBusinessName() %></h3>
                                    <p class="vendor-type"><%= booking.getBusinessType() %></p>
                                </div>
                                
                                <div class="booking-details">
                                    <div class="detail-row">
                                        <span class="detail-label">Price:</span>
                                        <span class="detail-value">Rs. <%= booking.getPrice() %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Services:</span>
                                    </div>
                                    <ul class="services-list">
                                        <% for (String service : booking.getServices()) { %>
                                            <li class="service-item">
                                                <i class="fas fa-check-circle"></i>
                                                <%= service %>
                                            </li>
                                        <% } %>
                                    </ul>
                                </div>
                                
                                <div class="booking-actions">
                                    <button class="action-button view-details" 
                                            onclick="viewBookingDetails('<%= booking.getVendorUsername() %>')">
                                        <i class="fas fa-eye"></i>
                                        View Details
                                    </button>
                                    <button class="action-button cancel-booking" 
                                            onclick="cancelBooking('<%= booking.getVendorUsername() %>')">
                                        <i class="fas fa-times"></i>
                                        Cancel
                                    </button>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } %>
            </div>
        </main>
    </div>

    <script>
        // Function to view booking details
        function viewBookingDetails(vendorUsername) {
            // Implement view details functionality
            alert('Viewing details for vendor: ' + vendorUsername);
        }

        // Function to cancel booking
        function cancelBooking(vendorUsername) {
            if (confirm('Are you sure you want to cancel this booking?')) {
                // Implement cancel booking functionality
                fetch('BookingServlet', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=cancel&vendorUsername=' + vendorUsername
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        location.reload();
                    } else {
                        alert('Failed to cancel booking: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while canceling the booking');
                });
            }
        }

        // Update datetime display
        function updateTime() {
            const now = new Date();
            const timeString = now.toISOString()
                .replace('T', ' ')
                .substring(0, 19);
            document.querySelector('.datetime-display span').textContent = timeString;
        }
        setInterval(updateTime, 1000);
    </script>

    <%!
        // Helper method to get appropriate icon for vendor type
        private String getVendorIcon(String businessType) {
            switch (businessType.toUpperCase()) {
                case "PHOTOGRAPHY":
                    return "fas fa-camera";
                case "CATERING":
                    return "fas fa-utensils";
                case "VENUE":
                    return "fas fa-building";
                case "DECORATION":
                    return "fas fa-paint-brush";
                case "MUSIC":
                    return "fas fa-music";
                default:
                    return "fas fa-store";
            }
        }
    %>
</body>
</html>