<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wedding Planning | Forever Dreams</title>
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Montserrat:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Add Flatpickr for better date/time picking -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
    <style>
        /* CSS variables and basic styles */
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

        .planning-container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 2rem;
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 5px 20px var(--shadow);
        }

        .planning-title {
            font-family: 'Great Vibes', cursive;
            font-size: 2.5rem;
            color: var(--accent);
            text-align: center;
            margin-bottom: 2rem;
            text-shadow: 2px 2px 4px var(--shadow);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            font-weight: 500;
            margin-bottom: 0.5rem;
            color: var(--accent);
        }

        .form-control {
            width: 100%;
            padding: 1rem;
            border: 2px solid var(--border);
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            margin-bottom: 1rem;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 3px var(--shadow);
        }

        .hotel-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .hotel-card {
            border: 2px solid var(--border);
            border-radius: 10px;
            padding: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .hotel-card:hover,
        .hotel-card.selected {
            border-color: var(--accent);
            background: var(--light);
            transform: translateY(-3px);
        }

        .hotel-card img {
            width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 5px;
            margin-bottom: 1rem;
        }

        .hotel-name {
            font-weight: 600;
            color: var(--accent);
            margin-bottom: 0.5rem;
        }

        .hotel-location {
            font-size: 0.9rem;
            color: var(--gray);
        }

        .submit-btn {
            background: var(--gradient);
            color: var(--white);
            border: none;
            padding: 1rem 2rem;
            border-radius: 10px;
            font-weight: 500;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px var(--shadow);
        }

        /* Buyer Information Styles */
        .buyer-info {
            background: var(--light);
            padding: 1.5rem;
            border-radius: 10px;
            margin-bottom: 1.5rem;
        }

        .buyer-info .form-control {
            background: var(--white);
        }

        /* Flatpickr customization */
        .flatpickr-calendar {
            border-radius: 15px;
            box-shadow: 0 5px 20px var(--shadow);
            border: none;
        }

        .flatpickr-day.selected {
            background: var(--accent);
            border-color: var(--accent);
        }
    </style>
</head>
<body>
    <div class="planning-container">
        <h1 class="planning-title">Plan Your Wedding</h1>
        <form id="weddingPlanningForm">
            <div class="form-group">
                <label class="form-label">Select Venue</label>
                <div class="hotel-grid">
                    <div class="hotel-card" data-hotel="Shangri-La Colombo">
                        <img src="path/to/shangri-la.jpg" alt="Shangri-La Colombo">
                        <div class="hotel-name">Shangri-La Colombo</div>
                        <div class="hotel-location">Colombo</div>
                    </div>
                    <div class="hotel-card" data-hotel="Cinnamon Grand">
                        <img src="path/to/cinnamon-grand.jpg" alt="Cinnamon Grand">
                        <div class="hotel-name">Cinnamon Grand</div>
                        <div class="hotel-location">Colombo</div>
                    </div>
                    <div class="hotel-card" data-hotel="Jetwing Blue">
                        <img src="path/to/jetwing-blue.jpg" alt="Jetwing Blue">
                        <div class="hotel-name">Jetwing Blue</div>
                        <div class="hotel-location">Negombo</div>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Select Date</label>
                <input type="text" id="weddingDate" class="form-control" placeholder="Choose your wedding date" required>
            </div>

            <div class="form-group">
                <label class="form-label">Select Time</label>
                <input type="text" id="weddingTime" class="form-control" placeholder="Choose your wedding time" required>
            </div>

            <div class="form-group buyer-info">
                <label class="form-label">Buyer Information</label>
                <input type="text" id="buyerName" class="form-control" placeholder="Full Name" required>
                <input type="email" id="buyerEmail" class="form-control" placeholder="Email" required>
                <input type="tel" id="buyerPhone" class="form-control" placeholder="Phone Number" required>
            </div>

            <button type="submit" class="submit-btn">Save Wedding Details</button>
        </form>
    </div>

    <script>
        // Initialize Flatpickr for date picker
        flatpickr("#weddingDate", {
            dateFormat: "Y-m-d",
            minDate: "today",
            disable: [
                function(date) {
                    return date < new Date();
                }
            ]
        });

        // Initialize Flatpickr for time picker
        flatpickr("#weddingTime", {
            enableTime: true,
            noCalendar: true,
            dateFormat: "H:i",
            time_24hr: true,
            minuteIncrement: 30
        });

        // Handle hotel selection
        document.querySelectorAll('.hotel-card').forEach(card => {
            card.addEventListener('click', () => {
                document.querySelectorAll('.hotel-card').forEach(c => {
                    c.classList.remove('selected');
                });
                card.classList.add('selected');
            });
        });

        // Form submission handler
      document.getElementById('weddingPlanningForm').addEventListener('submit', async (e) => {
    e.preventDefault();

    const selectedHotel = document.querySelector('.hotel-card.selected');
    if (!selectedHotel) {
        alert('Please select a venue');
        return;
    }

    const weddingDetails = {
        venue: selectedHotel.dataset.hotel,
        date: document.getElementById('weddingDate').value,
        time: document.getElementById('weddingTime').value,
        buyerName: document.getElementById('buyerName').value,
        buyerEmail: document.getElementById('buyerEmail').value,
        buyerPhone: document.getElementById('buyerPhone').value
    };

    try {
        const response = await fetch('saveWeddingDetails', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(weddingDetails)
        });

        const result = await response.json();

        if (response.ok && result.status === 'success') {
            window.location.href = 'dashboard.jsp';
        } else if (response.status === 401) {
            alert('Session expired. Please login again.');
            window.location.href = 'login.jsp';
        } else {
            throw new Error(result.message || 'Failed to save wedding details');
        }
    } catch (error) {
        console.error('Error:', error);
        alert('Failed to save wedding details. Please try again.');
    }
});
    </script>
</body>
</html>