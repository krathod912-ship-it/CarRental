
<%@ Page Title="Admin Dashboard - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="CarRental.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3>
        <small>ADMIN PANEL</small>

        <a class="admin-nav active" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>

        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>

    <main class="admin-content">
        <div class="admin-topbar">
            <div>
                <h2>Admin Dashboard</h2>
                <p>Welcome to GujaratDrive administration.</p>
            </div>
            <a class="admin-primary-link" href="AdminCars.aspx">+ Add New Car</a>
        </div>

        <div class="admin-stat-grid">
            <div class="admin-stat">
                <span>Total Bookings</span><h2>128</h2><small>All bookings</small>
            </div>
            <div class="admin-stat">
                <span>Total Cars</span><h2>24</h2><small>Fleet inventory</small>
            </div>
            <div class="admin-stat">
                <span>Registered Users</span><h2>86</h2><small>Customer accounts</small>
            </div>
            <div class="admin-stat">
                <span>Total Revenue</span><h2>₹2.45L</h2><small>Demo statistics</small>
            </div>
        </div>

        <section class="admin-panel">
            <div class="admin-panel-heading">
                <h3>Recent Bookings</h3>
                <a href="AdminBookings.aspx">View all bookings →</a>
            </div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Booking ID</th><th>Customer</th>
                            <th>Car</th><th>Pickup Branch</th><th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>GD-1001</td><td>Rahul Sharma</td>
                            <td>Maruti Swift</td><td>Surat</td>
                            <td><span class="admin-status status-green">Confirmed</span></td>
                        </tr>
                        <tr>
                            <td>GD-1002</td><td>Priya Patel</td>
                            <td>Hyundai Creta</td><td>Ahmedabad</td>
                            <td><span class="admin-status status-orange">Pending</span></td>
                        </tr>
                        <tr>
                            <td>GD-1003</td><td>Amit Desai</td>
                            <td>Toyota Innova</td><td>Rajkot</td>
                            <td><span class="admin-status status-blue">Completed</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Manage GujaratDrive</h3></div>
            <div class="admin-quick-actions">
                <a href="AdminCars.aspx">
                    <strong>🚘 Manage Cars</strong>
                    <span>Add vehicles, prices and availability.</span>
                </a>
                <a href="AdminLocations.aspx">
                    <strong>📍 Manage Locations</strong>
                    <span>Manage pickup and return branches.</span>
                </a>
                <a href="AdminBookings.aspx">
                    <strong>📅 Manage Bookings</strong>
                    <span>Review customer reservations.</span>
                </a>
                <a href="AdminUsers.aspx">
                    <strong>👥 Manage Users</strong>
                    <span>View customer accounts.</span>
                </a>
                <a href="AdminPayments.aspx">
                    <strong>₹ Manage Payments</strong>
                    <span>Review payment transactions.</span>
                </a>
                <a href="AdminReviews.aspx">
                    <strong>⭐ Manage Reviews</strong>
                    <span>Review customer feedback.</span>
                </a>
            </div>
        </section>

        <p class="admin-demo-note">
            Dashboard values are demo data until database integration.
        </p>
    </main>
</div>
</asp:Content>