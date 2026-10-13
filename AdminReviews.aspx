
<%@ Page Title="Admin Reviews - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminReviews.aspx.cs" Inherits="CarRental.AdminReviews" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav active" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>
    <main class="admin-content">
        <div class="admin-topbar"><div><h2>Customer Reviews</h2><p>Review customer feedback and moderation status.</p></div></div>
        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Average Rating</span><h2>4.8 / 5</h2><small>Across demo reviews</small></div>
            <div class="admin-stat"><span>Total Reviews</span><h2>1,248</h2><small>All submitted reviews</small></div>
            <div class="admin-stat"><span>Needs Review</span><h2>12</h2><small>Awaiting moderation</small></div>
            <div class="admin-stat"><span>Published</span><h2>1,210</h2><small>Visible to customers</small></div>
        </div>
        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Recent Customer Feedback</h3></div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead><tr><th>Customer</th><th>Car</th><th>Rating</th><th>Review</th><th>Date</th><th>Moderation</th></tr></thead>
                    <tbody>
                        <tr>
                            <td>Rahul Sharma</td><td>Maruti Swift</td><td>★★★★★</td>
                            <td>Clean car and smooth pickup process.</td><td>08 Oct 2026</td>
                            <td><span class="admin-status status-green">Published</span></td>
                        </tr>
                        <tr>
                            <td>Priya Patel</td><td>Hyundai Creta</td><td>★★★★☆</td>
                            <td>Comfortable ride and helpful staff.</td><td>09 Oct 2026</td>
                            <td><span class="admin-status status-orange">Pending</span></td>
                        </tr>
                        <tr>
                            <td>Amit Desai</td><td>Toyota Innova</td><td>★★★☆☆</td>
                            <td>Car was good, but pickup took longer.</td><td>09 Oct 2026</td>
                            <td><span class="admin-status status-orange">Pending</span></td>
                        </tr>
                        <tr>
                            <td>Neha Shah</td><td>Tata Nexon</td><td>★★★★★</td>
                            <td>Excellent service and easy return.</td><td>10 Oct 2026</td>
                            <td><span class="admin-status status-green">Published</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <p class="admin-demo-note">Reviews are sample records. Moderation actions can be connected later.</p>
        </section>
    </main>
</div>
</asp:Content>