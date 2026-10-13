
<%@ Page Title="Admin Users - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminUsers.aspx.cs" Inherits="CarRental.AdminUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav active" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>
    <main class="admin-content">
        <div class="admin-topbar"><div><h2>User Management</h2><p>View registered customers and their account information.</p></div></div>
        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Total Users</span><h2>86</h2><small>Registered accounts</small></div>
            <div class="admin-stat"><span>Active Users</span><h2>78</h2><small>Active accounts</small></div>
            <div class="admin-stat"><span>New This Month</span><h2>14</h2><small>Recent registrations</small></div>
            <div class="admin-stat"><span>Restricted</span><h2>3</h2><small>Demo count</small></div>
        </div>
        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Registered Users</h3></div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead><tr><th>User ID</th><th>Customer</th><th>Email</th><th>Phone</th><th>Bookings</th><th>Status</th></tr></thead>
                    <tbody>
                        <tr><td>U-001</td><td><strong>Rahul Sharma</strong></td><td>rahul@example.com</td><td>98XXXXXX21</td><td>5</td><td><span class="admin-status status-green">Active</span></td></tr>
                        <tr><td>U-002</td><td><strong>Priya Patel</strong></td><td>priya@example.com</td><td>97XXXXXX42</td><td>3</td><td><span class="admin-status status-green">Active</span></td></tr>
                        <tr><td>U-003</td><td><strong>Amit Desai</strong></td><td>amit@example.com</td><td>96XXXXXX13</td><td>7</td><td><span class="admin-status status-orange">Review</span></td></tr>
                        <tr><td>U-004</td><td><strong>Neha Shah</strong></td><td>neha@example.com</td><td>95XXXXXX64</td><td>2</td><td><span class="admin-status status-green">Active</span></td></tr>
                        <tr><td>U-005</td><td><strong>Karan Patel</strong></td><td>karan@example.com</td><td>94XXXXXX35</td><td>1</td><td><span class="admin-status status-red">Restricted</span></td></tr>
                    </tbody>
                </table>
            </div>
            <p class="admin-demo-note">User information shown here is illustrative demo data.</p>
        </section>
    </main>
</div>
</asp:Content>