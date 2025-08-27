
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.WeddingPlanner.services.BookingService" %>
<%@ page import="com.WeddingPlanner.model.Booking" %>
<%@ page import="java.util.List" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Manage Bookings</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Cursive', sans-serif;
        }
        .navbar {
            background-color: #ff6f61;
        }
        .navbar-brand, .navbar-nav .nav-link {
            color: #fff !important;
        }
        .table {
            margin-top: 20px;
        }
        .btn-custom {
            background-color: #ff6f61;
            color: #fff;
        }
        .btn-custom:hover {
            background-color: #e65a50;
        }
        .card {
            margin-bottom: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .dashboard-stats {
            background-color: #fff;
            border-radius: 5px;
            padding: 15px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .stats-number {
            font-size: 24px;
            font-weight: bold;
            color: #ff6f61;
        }
        .badge {
            padding: 8px 12px;
            border-radius: 20px;
            font-weight: 500;
        }
        .status-confirmed {
            background-color: #28a745;
            color: white;
        }
        .status-pending {
            background-color: #ffc107;
            color: #000;
        }
        .status-cancelled {
            background-color: #dc3545;
            color: white;
        }
        .user-info {
            color: #ff6f61;
            font-size: 0.9rem;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>

<!-- Main Content -->
<div class="container mt-4">
    <div class="row">
        <div class="col-md-12">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Admin Dashboard - Manage Bookings</h2>
                <div class="user-info">
                    <i class="bi bi-person-circle"></i> <%= session.getAttribute("username") %>
                    <br>
                    <i class="bi bi-clock"></i> 2025-05-20 05:34:37
                </div>
            </div>
            
            <!-- Dashboard Stats -->
            <div class="row">
                <div class="col-md-3">
                    <div class="dashboard-stats text-center">
                        <h5>Total Bookings</h5>
                        <div class="stats-number total-bookings">0</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="dashboard-stats text-center">
                        <h5>Pending</h5>
                        <div class="stats-number pending-bookings">0</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="dashboard-stats text-center">
                        <h5>Confirmed</h5>
                        <div class="stats-number confirmed-bookings">0</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="dashboard-stats text-center">
                        <h5>This Month</h5>
                        <div class="stats-number monthly-bookings">0</div>
                    </div>
                </div>
            </div>

            <!-- Search and Filter -->
            <div class="card mt-3">
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="input-group mb-3">
                                <input type="text" class="form-control" placeholder="Search bookings" id="searchBookings">
                                <button class="btn btn-custom" type="button"><i class="bi bi-search"></i></button>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <select class="form-select" id="statusFilter">
                                <option value="">All Status</option>
                                <option value="pending">Pending</option>
                                <option value="confirmed">Confirmed</option>
                                <option value="cancelled">Cancelled</option>
                            </select>
                        </div>
                        <div class="col-md-2">
                            <select class="form-select" id="vendorFilter">
                                <option value="">All Vendors</option>
                                <!-- Will be populated dynamically -->
                            </select>
                        </div>
                        <div class="col-md-2">
                            <input type="date" class="form-control" id="dateFilter">
                        </div>
                        <div class="col-md-2">
                            <button class="btn btn-custom w-100" onclick="applyFilters()">Apply Filters</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Bookings Table -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4>All Bookings</h4>
                    <div class="btn-group">
                        <button type="button" class="btn btn-sm btn-outline-secondary filter-btn" data-filter="all">All</button>
                        <button type="button" class="btn btn-sm btn-outline-warning filter-btn" data-filter="pending">Pending</button>
                        <button type="button" class="btn btn-sm btn-outline-success filter-btn" data-filter="confirmed">Confirmed</button>
                        <button type="button" class="btn btn-sm btn-outline-danger filter-btn" data-filter="cancelled">Cancelled</button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Client</th>
                                    <th>Vendor</th>
                                    <th>Service Type</th>
                                    <th>Date</th>
                                    <th>Amount</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    BookingService bookingService = new BookingService();
                                    List<Booking> allBookings = bookingService.getAllBookings(application);
                                    
                                    if(allBookings != null && !allBookings.isEmpty()) {
                                        for(Booking booking : allBookings) {
                                %>
                                <tr id="booking-<%= booking.getId() %>">
                                    <td><%= booking.getId() %></td>
                                    <td><%= booking.getBuyerUsername() %></td>
                                    <td><%= booking.getVendorUsername() %></td>
                                    <td><%= booking.getBusinessType() %></td>
                                    <td>2025-05-20</td>
                                    <td>Rs. <%= booking.getPrice() %></td>
                                    <td><span class="badge status-confirmed">Confirmed</span></td>
                                    <td>
                                        <div class="btn-group">
                                            <button class="btn btn-sm btn-outline-secondary" onclick="viewBooking('<%= booking.getId() %>')">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                            <button class="btn btn-sm btn-outline-danger" onclick="deleteBooking('<%= booking.getId() %>')">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <%
                                        }
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Delete booking function
// Replace the existing deleteBooking function in admin-dashboard.jsp
function deleteBooking(bookingId) {
    if (!confirm('Are you sure you want to delete this booking?')) {
        return;
    }

    fetch('deleteBooking', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: 'bookingId=' + encodeURIComponent(bookingId)
    })
    .then(response => {
        if (!response.ok) {
            throw new Error('Network response was not ok');
        }
        return response.json();
    })
    .then(data => {
        if (data.success) {
            // Remove the row from the table
            const row = document.getElementById('booking-' + bookingId);
            if (row) {
                row.remove();
                // Update the statistics
                updateStats();
            }
            alert('Booking deleted successfully');
        } else {
            alert(data.message || 'Failed to delete booking');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('An error occurred while deleting the booking: ' + error.message);
    });
}

// View booking details
function viewBooking(bookingId) {
    // Implement viewing functionality
    alert('Viewing booking: ' + bookingId);
}

// Apply filters
function applyFilters() {
    const status = document.getElementById('statusFilter').value;
    const vendor = document.getElementById('vendorFilter').value;
    const date = document.getElementById('dateFilter').value;
    const search = document.getElementById('searchBookings').value;
    
    // Implement filtering logic here
    console.log('Applying filters:', { status, vendor, date, search });
}

// Update statistics
function updateStats() {
    const rows = document.querySelectorAll('tbody tr');
    const stats = {
        total: rows.length,
        pending: 0,
        confirmed: 0,
        monthly: 0
    };
    
    rows.forEach(row => {
        const status = row.querySelector('.badge').textContent;
        if(status === 'Pending') stats.pending++;
        if(status === 'Confirmed') stats.confirmed++;
        
        // Check if booking is from current month
        const date = new Date(row.querySelector('td:nth-child(5)').textContent);
        if(date.getMonth() === new Date().getMonth()) stats.monthly++;
    });
    
    document.querySelector('.total-bookings').textContent = stats.total;
    document.querySelector('.pending-bookings').textContent = stats.pending;
    document.querySelector('.confirmed-bookings').textContent = stats.confirmed;
    document.querySelector('.monthly-bookings').textContent = stats.monthly;
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    updateStats();
    
    // Add click handlers for filter buttons
    document.querySelectorAll('.filter-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const filter = this.dataset.filter;
            // Implement filter logic here
        });
    });
});
</script>

</body>
</html>