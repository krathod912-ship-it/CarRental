
<%@ Page Title="Admin Bookings - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminBookings.aspx.cs" Inherits="CarRental.AdminBookings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav active" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>
    <main class="admin-content">
        <div class="admin-topbar">
            <div><h2>Booking Management</h2><p>Monitor and manage customer car bookings.</p></div>
        </div>
        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Total Bookings</span><h2>128</h2><small>All records</small></div>
            <div class="admin-stat"><span>Confirmed</span><h2>64</h2><small>Approved bookings</small></div>
            <div class="admin-stat"><span>Pending</span><h2>18</h2><small>Awaiting confirmation</small></div>
            <div class="admin-stat"><span>Cancelled</span><h2>12</h2><small>Cancelled bookings</small></div>
        </div>
        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>All Bookings</h3></div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead><tr><th>Booking ID</th><th>Customer</th><th>Car</th><th>Pickup</th><th>Return</th><th>Amount</th><th>Status</th></tr></thead>
                    <tbody>
                        <tr><td>GD-1001</td><td>Rahul Sharma</td><td>Maruti Swift</td><td>Surat</td><td>Surat</td><td>₹3,000</td><td><span class="admin-status status-green">Confirmed</span></td></tr>
                        <tr><td>GD-1002</td><td>Priya Patel</td><td>Hyundai Creta</td><td>Ahmedabad</td><td>Ahmedabad</td><td>₹5,000</td><td><span class="admin-status status-orange">Pending</span></td></tr>
                        <tr><td>GD-1003</td><td>Amit Desai</td><td>Toyota Innova</td><td>Rajkot</td><td>Rajkot</td><td>₹7,000</td><td><span class="admin-status status-blue">Completed</span></td></tr>
                        <tr><td>GD-1004</td><td>Neha Shah</td><td>Tata Nexon</td><td>Vadodara</td><td>Surat</td><td>₹4,000</td><td><span class="admin-status status-red">Cancelled</span></td></tr>
                        <tr><td>GD-1005</td><td>Karan Patel</td><td>Hyundai Creta</td><td>Surat</td><td>Surat</td><td>₹2,500</td><td><span class="admin-status status-green">Confirmed</span></td></tr>
                    </tbody>
                </table>
            </div>
            <p class="admin-demo-note">These bookings are sample records for the interface.</p>
        </section>
    </main>
</div>
</asp:Content>