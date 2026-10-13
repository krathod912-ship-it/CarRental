
<%@ Page Title="Admin Payments - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminPayments.aspx.cs" Inherits="CarRental.AdminPayments" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav active" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>
    <main class="admin-content">
        <div class="admin-topbar"><div><h2>Payment Overview</h2><p>Review transaction records and payment status.</p></div></div>
        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Total Revenue</span><h2>₹2,45,000</h2><small>Demo amount</small></div>
            <div class="admin-stat"><span>Pending Payments</span><h2>₹18,000</h2><small>Awaiting payment</small></div>
            <div class="admin-stat"><span>Successful Payments</span><h2>112</h2><small>Completed transactions</small></div>
            <div class="admin-stat"><span>Success Rate</span><h2>98.2%</h2><small>Demo statistic</small></div>
        </div>
        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Recent Transactions</h3></div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead><tr><th>Transaction ID</th><th>Booking ID</th><th>Customer</th><th>Date</th><th>Method</th><th>Amount</th><th>Status</th></tr></thead>
                    <tbody>
                        <tr><td>TX-5001</td><td>GD-1001</td><td>Rahul Sharma</td><td>08 Oct 2026</td><td>UPI</td><td>₹3,000</td><td><span class="admin-status status-green">Successful</span></td></tr>
                        <tr><td>TX-5002</td><td>GD-1002</td><td>Priya Patel</td><td>09 Oct 2026</td><td>Card</td><td>₹5,000</td><td><span class="admin-status status-orange">Pending</span></td></tr>
                        <tr><td>TX-5003</td><td>GD-1003</td><td>Amit Desai</td><td>09 Oct 2026</td><td>UPI</td><td>₹7,000</td><td><span class="admin-status status-green">Successful</span></td></tr>
                        <tr><td>TX-5004</td><td>GD-1004</td><td>Neha Shah</td><td>10 Oct 2026</td><td>Card</td><td>₹4,000</td><td><span class="admin-status status-red">Failed</span></td></tr>
                        <tr><td>TX-5005</td><td>GD-1005</td><td>Karan Patel</td><td>10 Oct 2026</td><td>Net Banking</td><td>₹2,500</td><td><span class="admin-status status-green">Successful</span></td></tr>
                    </tbody>
                </table>
            </div>
            <p class="admin-demo-note">These transactions are examples only. No real payment processing is connected.</p>
        </section>
    </main>
</div>
</asp:Content>