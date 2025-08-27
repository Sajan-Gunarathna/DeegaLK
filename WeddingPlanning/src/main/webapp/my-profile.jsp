<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in and is a BUYER
    String userType = (String) session.getAttribute("userType");
    if (userType == null || !userType.equals("BUYER")) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get user details from session
    String username = (String) session.getAttribute("username");
    String firstName = (String) session.getAttribute("firstName");
    String lastName = (String) session.getAttribute("lastName");
    String email = (String) session.getAttribute("email");
    String loginTime = (String) session.getAttribute("loginTime");
    String currentDateTime = "2025-05-21 08:25:44"; // Current system time
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | DeegaLK</title>
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Montserrat:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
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

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Montserrat', sans-serif;
        }

        body {
            background: var(--light);
            color: var(--dark);
            line-height: 1.6;
        }

        .main-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 280px;
            background: var(--white);
            box-shadow: 2px 0 20px var(--shadow);
            padding: 2rem;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            z-index: 1000;
        }

        .brand {
            font-family: 'Great Vibes', cursive;
            font-size: 2.5rem;
            color: var(--accent);
            text-align: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--border);
            text-shadow: 2px 2px 4px var(--shadow);
        }

        .nav-menu {
            margin-bottom: 2rem;
        }

        .nav-title {
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--gray);
            margin-bottom: 1rem;
            padding-left: 1rem;
            position: relative;
        }

        .nav-title::before {
            content: '♡';
            position: absolute;
            left: 0;
            color: var(--accent);
        }

        .nav-list {
            list-style: none;
        }

        .nav-item {
            margin-bottom: 0.5rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem;
            color: var(--dark);
            text-decoration: none;
            border-radius: 15px;
            transition: all 0.3s ease;
            background: transparent;
        }

        .nav-link:hover, .nav-link.active {
            background: var(--gradient);
            color: var(--white);
            transform: translateX(5px);
            box-shadow: 0 5px 15px var(--shadow);
        }

        /* Main Content Styles */
        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 2rem;
        }

        /* Top Bar Styles */
        .top-bar {
            background: var(--white);
            padding: 1rem 2rem;
            border-radius: 20px;
            box-shadow: 0 5px 20px var(--shadow);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
        }

        .top-bar::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: var(--gradient);
        }

        .datetime-display {
            display: flex;
            align-items: center;
            gap: 1rem;
            color: var(--accent);
        }

        .datetime-display i {
            font-size: 1.2rem;
        }

        /* Profile Container Styles */
        .profile-container {
            max-width: 800px;
            margin: 0 auto;
            background: var(--white);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 5px 20px var(--shadow);
        }

        .profile-header {
            text-align: center;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 2px solid var(--border);
        }

        .profile-avatar {
            width: 150px;
            height: 150px;
            background: var(--gradient);
            border-radius: 50%;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 4rem;
            color: var(--white);
            font-family: 'Great Vibes', cursive;
            box-shadow: 0 5px 15px var(--shadow);
            border: 5px solid var(--white);
        }

        .profile-name {
            font-family: 'Great Vibes', cursive;
            font-size: 2.5rem;
            color: var(--accent);
            margin-bottom: 0.5rem;
        }

        .profile-role {
            color: var(--gray);
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background-color: var(--white);
            margin: 15% auto;
            padding: 2rem;
            border-radius: 20px;
            width: 80%;
            max-width: 500px;
            position: relative;
            box-shadow: 0 5px 20px var(--shadow);
        }

        .close {
            position: absolute;
            right: 1rem;
            top: 1rem;
            font-size: 1.5rem;
            cursor: pointer;
            color: var(--gray);
        }

        /* Form Styles */
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }

        .form-group input {
            width: 100%;
            padding: 0.8rem;
            border: 2px solid var(--border);
            border-radius: 10px;
            font-size: 1rem;
        }

        /* Button Styles */
        .btn {
            padding: 0.8rem 1.5rem;
            border: none;
            border-radius: 15px;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: var(--gradient);
            color: var(--white);
        }

        .btn-danger {
            background: var(--danger);
            color: var(--white);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px var(--shadow);
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="brand">
                <i class="fas fa-heart"></i> DeegaLK
            </div>
            
            <nav class="nav-menu">
                <h3 class="nav-title">Wedding Journey</h3>
                <ul class="nav-list">
                    <li class="nav-item">
                        <a href="buyer-dashboard.jsp" class="nav-link">
                            <i class="fas fa-home"></i>
                            My Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="my-profile.jsp" class="nav-link active">
                            <i class="fas fa-home"></i>
                            My Profile
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="vendor-listings.jsp" class="nav-link">
                            <i class="fas fa-gem"></i>
                            Wedding Vendors
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="my-bookings.jsp" class="nav-link">
                            <i class="fas fa-calendar-heart"></i>
                            My Bookings
                        </a>
                    </li>
                </ul>
            </nav>

            <nav class="nav-menu">
                <h3 class="nav-title">Planning & Details</h3>
                <ul class="nav-list">
                    <li class="nav-item">
                        <a href="wedding-planning.jsp" class="nav-link">
                            <i class="fas fa-tasks"></i>
                            Wedding Planning
                        </a>
                    </li>
                    
                </ul>
            </nav>

            <nav class="nav-menu">
                <h3 class="nav-title">Account</h3>
                <ul class="nav-list">
                    <li class="nav-item">
                      
                    </li>
                    <li class="nav-item">
                        <a href="index.jsp" class="nav-link">
                            <i class="fas fa-sign-out-alt"></i>
                            Logout
                        </a>
                    </li>
                </ul>
            </nav>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <!-- Top Bar with DateTime -->
            <div class="top-bar">
                <div class="datetime-display">
                    <i class="far fa-clock"></i>
                    <span><%= currentDateTime %></span>
                </div>
            </div>

            <!-- Profile Content -->
            <div class="profile-container">
                <div class="profile-header">
                    <div class="profile-avatar">
                        <%= firstName.substring(0, 1).toUpperCase() %>
                    </div>
                    <h1 class="profile-name"><%= firstName + " " + lastName %></h1>
                    <div class="profile-role">
                        <i class="fas fa-user"></i> Beloved Bride/Groom
                    </div>
                </div>

                <div class="profile-details">
                    <div class="detail-card">
                        <div class="detail-header">
                            <i class="fas fa-user"></i>
                            <h3 class="detail-title">Account Information</h3>
                        </div>
                        <div class="detail-content">
                            <p><strong>Username:</strong> <%= username %></p>
                            <p><strong>Email:</strong> <%= email %></p>
                            
                        </div>
                    </div>

                   

                    <div class="detail-card">
                        <div class="detail-header">
                            <i class="fas fa-calendar-check"></i>
                            <h3 class="detail-title">Account Status</h3>
                        </div>
                        <div class="detail-content">
                            <p><strong>Status:</strong> Active</p>
                            <p><strong>Member Since:</strong> <%= loginTime %></p>
                            <p><strong>Profile Completion:</strong> 0%</p>
                        </div>
                    </div>
                </div>

                <div class="profile-actions">
                    <button class="btn btn-primary" onclick="openModal('editProfileModal')">
                        <i class="fas fa-edit"></i> Edit Profile
                    </button>
                    <button class="btn btn-primary" onclick="openModal('changePasswordModal')">
                        <i class="fas fa-key"></i> Change Password
                    </button>
                    <button class="btn btn-danger" onclick="openModal('deleteAccountModal')">
                        <i class="fas fa-trash"></i> Delete Account
                    </button>
                </div>
            </div>

            <!-- Modals -->
            <!-- Edit Profile Modal -->
            <div id="editProfileModal" class="modal">
                <div class="modal-content">
                    <span class="close">&times;</span>
                    <h2>Edit Profile</h2>
                    <form action="UpdateProfileServlet" method="post">
                        <input type="hidden" name="action" value="updateProfile">
                        <div class="form-group">
                            <label for="firstName">First Name</label>
                            <input type="text" id="firstName" name="firstName" value="<%= firstName %>" required>
                        </div>
                        <div class="form-group">
                            <label for="lastName">Last Name</label>
                            <input type="text" id="lastName" name="lastName" value="<%= lastName %>" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" value="<%= email %>" required>
                        </div>
                        <button type="submit" class="btn btn-primary">Save Changes</button>
                    </form>
                </div>
            </div>

            <!-- Change Password Modal -->
            <div id="changePasswordModal" class="modal">
                <div class="modal-content">
                    <span class="close">&times;</span>
                    <h2>Change Password</h2>
                    <form action="UpdateProfileServlet" method="post">
                        <input type="hidden" name="action" value="changePassword">
                        <div class="form-group">
                            <label for="currentPassword">Current Password</label>
                            <input type="password" id="currentPassword" name="currentPassword" required>
                        </div>
                        <div class="form-group">
                            <label for="newPassword">New Password</label>
                            <input type="password" id="newPassword" name="newPassword" required>
                        </div>
                        <div class="form-group">
                            <label for="confirmPassword">Confirm New Password</label>
                            <input type="password" id="confirmPassword" name="confirmPassword" required>
                        </div>
                        <button type="submit" class="btn btn-primary">Change Password</button>
                    </form>
                </div>
            </div>

            <!-- Delete Account Modal -->
            <div id="deleteAccountModal" class="modal">
                <div class="modal-content">
                    <span class="close">&times;</span>
                    <h2>Delete Account</h2>
                    <p>Are you sure you want to delete your account? This action cannot be undone.</p>
                    <form action="UpdateProfileServlet" method="post">
                        <input type="hidden" name="action" value="deleteAccount">
                        <button type="submit" class="btn btn-danger">Yes, Delete My Account</button>
                        <button type="button" class="btn btn-primary close-modal">Cancel</button>
                    </form>
                </div>
            </div>
        </main>
    </div>

    <script>
        // Modal functionality
        function openModal(modalId) {
            document.getElementById(modalId).style.display = "block";
        }

        // Close modal when clicking outside or on close button
        window.onclick = function(event) {
            if (event.target.classList.contains('modal') || 
                event.target.classList.contains('close') || 
                event.target.classList.contains('close-modal')) {
                document.querySelectorAll('.modal').forEach(modal => {
                    modal.style.display = "none";
                });
            }
        }

        // Password validation
        document.querySelector('form[action="UpdateProfileServlet"]').addEventListener('submit', function(e) {
            if (e.target.querySelector('input[name="action"]').value === 'changePassword') {
                const newPass = document.getElementById('newPassword').value;
                const confirmPass = document.getElementById('confirmPassword').value;
                
                if (newPass !== confirmPass) {
                    e.preventDefault();
                    alert('New passwords do not match!');
                }
            }
        });

        // Show success/error messages
        <% if (request.getAttribute("success") != null) { %>
            alert('<%= request.getAttribute("success") %>');
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            alert('<%= request.getAttribute("error") %>');
        <% } %>

        // Update time display
        function updateTime() {
            const now = new Date();
            const timeString = now.toISOString().replace('T', ' ').substring(0, 19);
            document.querySelector('.datetime-display span').textContent = timeString;
        }
        setInterval(updateTime, 1000);
    </script>
</body>
</html>