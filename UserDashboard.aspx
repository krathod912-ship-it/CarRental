
<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Customer Dashboard - GujaratDrive</title>
    <link href="Content/CarRental.css" rel="stylesheet" />
</head>
<body>
<form id="dashboardForm" runat="server">
<div class="customer-app">

    <aside class="customer-sidebar">
        <a href="UserDashboard.aspx" class="customer-logo">
            GujaratDrive
            <small>Premium Car Rentals</small>
        </a>

        <div class="customer-mini-profile">
            <div class="customer-avatar">RP</div>
            <div>
                <strong>Rajesh Patel</strong>
                <small>Premium Member</small>
            </div>
        </div>

        <nav class="customer-nav">
            <a class="customer-nav-link active" href="UserDashboard.aspx">
                <span>▦</span> Dashboard
            </a>
            <a class="customer-nav-link" href="MyBookings.aspx">
                <span>▤</span> My Bookings
            </a>
            <a class="customer-nav-link" href="Cars.aspx">
                <span>♡</span> Favourite Cars
            </a>
            <a class="customer-nav-link" href="UserProfile.aspx">
                <span>♙</span> Profile
            </a>
            <a class="customer-nav-link" href="Contact.aspx">
                <span>ⓘ</span> Help &amp; Support
            </a>
        </nav>

        <a href="Login.aspx" class="customer-logout">⇥ &nbsp; Logout</a>
    </aside>

    <main class="customer-main">

        <header class="customer-page-header">
            <div>
                <h1>Welcome back, Rajesh!</h1>
                <p>Here is an overview of your premium rentals.</p>
            </div>
            <a href="Cars.aspx" class="customer-orange-button">+ New Booking</a>
        </header>

        <section class="customer-stats">
            <article class="customer-stat-card">
                <span class="customer-stat-icon">▣</span>
                <small>Upcoming Bookings</small>
                <strong>1</strong>
                <span class="customer-stat-note">Next trip coming up</span>
            </article>

            <article class="customer-stat-card">
                <span class="customer-stat-icon">♧</span>
                <small>Total Kilometers</small>
                <strong>450 <small>km</small></strong>
                <span class="customer-stat-note">Across your rentals</span>
            </article>

            <article class="customer-stat-card customer-rewards-card">
                <span class="customer-stat-icon">◇</span>
                <small>Reward Points</small>
                <strong>1,250</strong>
                <span class="customer-reward-note">Redeem your points</span>
            </article>
        </section>

        <section class="customer-reservations">
            <div class="customer-section-heading">
                <h2>Current Reservation</h2>
                <span class="customer-demo-label">DEMO DATA</span>
            </div>

            <article class="customer-reservation-card">
                <img class="customer-reservation-image"
                     src="images/creta.png"
                     alt="Hyundai Creta" />

                <div class="customer-reservation-info">
                    <div class="customer-reservation-title">
                        <div>
                            <h3>Hyundai Creta</h3>
                            <p>SUV · Automatic · 5 Seats</p>
                        </div>
                        <span class="customer-booking-id">Booking GD-B492</span>
                    </div>

                    <div class="customer-reservation-tags">
                        <span>Auto</span>
                        <span>Diesel</span>
                        <span>5 Seats</span>
                    </div>

                    <div class="customer-trip-info">
                        <div>
                            <small>⌖ PICK-UP · OCT 24, 10:00 AM</small>
                            <strong>Ahmedabad Airport Terminal 1</strong>
                        </div>
                        <div>
                            <small>⌖ DROP-OFF · OCT 27, 10:00 AM</small>
                            <strong>Surat City Center Branch</strong>
                        </div>
                    </div>

                    <div class="customer-reservation-actions">
                        <a href="CarDetails.aspx?car=creta"
                           class="customer-outline-button">View Details</a>
                        <button type="button"
                                class="customer-orange-button"
                                onclick="alert('Demo only: pickup details will be available after the booking system is connected to the database.')">
                            Pick Up
                        </button>
                    </div>
                </div>
            </article>
        </section>

        <footer class="customer-main-footer">
            © GujaratDrive · Premium Car Rentals
        </footer>

    </main>
</div>
</form>
</body>
</html>