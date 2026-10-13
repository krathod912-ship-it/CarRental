
<%@ Page Title="Branch Returns - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BranchReturns.aspx.cs" Inherits="CarRental.BranchReturns" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="branch-dashboard">

        <aside class="branch-sidebar">
            <h3>Branch Logistics</h3>
            <p class="branch-subtitle">Staff Management</p>

            <a class="branch-nav" href="BranchPickups.aspx">Today's Pickups</a>
            <a class="branch-nav active" href="BranchReturns.aspx">Today's Returns</a>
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
                    <p>Vehicle return management</p>
                </div>
                <span class="branch-staff">Branch Staff</span>
            </div>

            <div class="branch-stats">
                <div class="branch-stat">
                    <span>Expected Returns</span>
                    <h2>9</h2>
                    <small>Scheduled for today</small>
                </div>
                <div class="branch-stat">
                    <span>Returned Today</span>
                    <h2>4</h2>
                    <small>Vehicles checked in</small>
                </div>
                <div class="branch-stat dark-stat">
                    <span>Overdue Returns</span>
                    <h2>2</h2>
                    <small>Require follow-up</small>
                </div>
            </div>

            <section class="branch-panel">
                <div class="branch-panel-heading">
                    <h3>Today's Returns</h3>
                    <asp:TextBox ID="txtSearchReturn" runat="server"
                        CssClass="branch-search" placeholder="Search customer or car..." />
                </div>

                <div class="branch-table-wrap">
                    <table class="branch-table">
                        <thead>
                            <tr>
                                <th>Return Time</th>
                                <th>Customer Name</th>
                                <th>Car</th>
                                <th>Booking ID</th>
                                <th>Status / Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>10:30 AM</td>
                                <td><strong>Neha Shah</strong><small>BK-2001</small></td>
                                <td>Maruti Swift<small>Petrol · Manual</small></td>
                                <td>GD-2001</td>
                                <td>
                                    <asp:Button ID="btnReturn1" runat="server"
                                        Text="Mark as Returned" CssClass="branch-action"
                                        OnClick="btnReturn1_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>12:00 PM</td>
                                <td><strong>Karan Patel</strong><small>BK-2002</small></td>
                                <td>Hyundai Creta<small>Diesel · Automatic</small></td>
                                <td>GD-2002</td>
                                <td>
                                    <asp:Button ID="btnReturn2" runat="server"
                                        Text="Inspect Car" CssClass="branch-action secondary-action"
                                        OnClick="btnReturn2_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td>02:00 PM</td>
                                <td><strong>Mehul Desai</strong><small>BK-2003</small></td>
                                <td>Toyota Innova<small>Diesel · Automatic</small></td>
                                <td>GD-2003</td>
                                <td>
                                    <asp:Button ID="btnReturn3" runat="server"
                                        Text="Mark as Returned" CssClass="branch-action"
                                        OnClick="btnReturn3_Click" />
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <asp:Label ID="lblReturnMessage" runat="server"
                    CssClass="branch-message" />
            </section>

            <section class="branch-panel">
                <div class="branch-panel-heading">
                    <h3>Return Inspection Checklist</h3>
                </div>
                <div class="branch-overview">
                    <div><strong>Exterior & Body</strong><span>Check for damage</span></div>
                    <div><strong>Fuel Level</strong><span>Record fuel status</span></div>
                    <div><strong>Interior & Documents</strong><span>Check cleanliness and keys</span></div>
                </div>
            </section>
        </main>
    </div>
</asp:Content>