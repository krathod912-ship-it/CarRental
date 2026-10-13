
<%@ Page Title="Branch Pickups - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BranchPickups.aspx.cs" Inherits="CarRental.BranchPickups" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="branch-dashboard">

        <aside class="branch-sidebar">
            <h3>Branch Logistics</h3>
            <p class="branch-subtitle">Staff Management</p>

            <a class="branch-nav active" href="BranchPickups.aspx">Today's Pickups</a>
            <a class="branch-nav" href="BranchReturns.aspx">Today's Returns</a>
            <a class="branch-nav" href="BranchPickups.aspx">All Bookings</a>
            <a class="branch-nav" href="BranchPickups.aspx">Car Status</a>

            <div class="branch-logout">
                <a href="Login.aspx">↪ Logout</a>
            </div>
        </aside>

        <main class="branch-main">
            <div class="branch-heading">
                <div>
                    <h2>Kathargam Branch — Surat</h2>
                    <p>Branch operations and vehicle tracking</p>
                </div>
                <span class="branch-staff">Branch Staff</span>
            </div>

            <div class="branch-stats">
                <div class="branch-stat">
                    <span>Pending Pickups</span>
                    <h2>12</h2>
                    <small>Vehicles awaiting pickup</small>
                </div>
                <div class="branch-stat">
                    <span>Completed Pickups</span>
                    <h2>8</h2>
                    <small>Completed today</small>
                </div>
                <div class="branch-stat dark-stat">
                    <span>Cars Available</span>
                    <h2>5</h2>
                    <small>Ready for booking</small>
                </div>
            </div>

            <section class="branch-panel">
                <div class="branch-panel-heading">
                    <h3>Today's Pickups</h3>
                    <asp:TextBox ID="txtSearchPickup" runat="server"
                        CssClass="branch-search" placeholder="Search customer or car..." />
                </div>

                <div class="branch-table-wrap">
                    <table class="branch-table">
                        <thead>
                            <tr>
                                <th>Pickup Time</th>
                                <th>Customer Name</th>
                                <th>Car</th>
                                <th>Booking ID</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>10:00 AM</td>
                                <td><strong>Rahul Sharma</strong><small>BK-1001</small></td>
                                <td>Maruti Swift<small>Petrol · Manual</small></td>
                                <td>GD-1001</td>
                                <td>
                                    <asp:Button ID="btnPickup1" runat="server"
                                        Text="Hand Over Car" CssClass="branch-action"
                                        OnClick="btnPickup1_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>11:30 AM</td>
                                <td><strong>Priya Patel</strong><small>BK-1002</small></td>
                                <td>Hyundai Creta<small>Diesel · Automatic</small></td>
                                <td>GD-1002</td>
                                <td>
                                    <asp:Button ID="btnPickup2" runat="server"
                                        Text="Prepare Car" CssClass="branch-action secondary-action"
                                        OnClick="btnPickup2_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>01:00 PM</td>
                                <td><strong>Amit Desai</strong><small>BK-1003</small></td>
                                <td>Toyota Innova<small>Diesel · Automatic</small></td>
                                <td>GD-1003</td>
                                <td>
                                    <asp:Button ID="btnPickup3" runat="server"
                                        Text="Prepare Car" CssClass="branch-action secondary-action"
                                        OnClick="btnPickup3_Click" />
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <asp:Label ID="lblPickupMessage" runat="server"
                    CssClass="branch-message" />
            </section>

            <section class="branch-panel">
                <div class="branch-panel-heading">
                    <h3>Branch Vehicle Overview</h3>
                </div>
                <div class="branch-overview">
                    <div><strong>Ready for Pickup</strong><span>5 cars</span></div>
                    <div><strong>Currently Rented</strong><span>12 cars</span></div>
                    <div><strong>Under Maintenance</strong><span>2 cars</span></div>
                </div>
            </section>
        </main>
    </div>
</asp:Content>