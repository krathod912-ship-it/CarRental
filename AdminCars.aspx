
<%@ Page Title="Manage Cars - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminCars.aspx.cs" Inherits="CarRental.AdminCars" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav active" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>

    <main class="admin-content">
        <div class="admin-topbar">
            <div><h2>Fleet Management</h2><p>Manage your cars, rates and availability.</p></div>
            <a class="admin-primary-link" href="#addCarForm">+ Add New Car</a>
        </div>

        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Total Cars</span><h2>24</h2><small>All vehicles</small></div>
            <div class="admin-stat"><span>Available</span><h2>16</h2><small>Ready to book</small></div>
            <div class="admin-stat"><span>Rented</span><h2>6</h2><small>Currently in use</small></div>
            <div class="admin-stat"><span>Maintenance</span><h2>2</h2><small>Unavailable</small></div>
        </div>

        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>All Cars</h3></div>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <thead><tr><th>Car</th><th>Fuel</th><th>Transmission</th><th>Price / Day</th><th>Status</th></tr></thead>
                    <tbody>
                        <tr><td><strong>Maruti Swift</strong><small>Hatchback · 5 seats</small></td><td>Petrol</td><td>Manual</td><td>₹1,500</td><td><span class="admin-status status-green">Available</span></td></tr>
                        <tr><td><strong>Hyundai Creta</strong><small>SUV · 5 seats</small></td><td>Diesel</td><td>Automatic</td><td>₹2,500</td><td><span class="admin-status status-orange">Rented</span></td></tr>
                        <tr><td><strong>Toyota Innova</strong><small>MUV · 7 seats</small></td><td>Diesel</td><td>Automatic</td><td>₹3,500</td><td><span class="admin-status status-green">Available</span></td></tr>
                        <tr><td><strong>Tata Nexon</strong><small>SUV · 5 seats</small></td><td>Petrol</td><td>Manual</td><td>₹2,000</td><td><span class="admin-status status-red">Maintenance</span></td></tr>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="admin-panel" id="addCarForm">
            <div class="admin-panel-heading"><h3>Add New Car</h3><span class="admin-status status-orange">New vehicle</span></div>

            <div class="admin-form-grid">
                <div class="admin-field">
                    <label>Car Name</label>
                    <asp:TextBox ID="txtCarName" runat="server" placeholder="e.g. Hyundai Venue" />
                    <asp:RequiredFieldValidator ID="rfvCarName" runat="server" ControlToValidate="txtCarName" ErrorMessage="Enter the car name." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddCar" />
                </div>
                <div class="admin-field">
                    <label>Car Type</label>
                    <asp:DropDownList ID="ddlCarType" runat="server">
                        <asp:ListItem Text="Select type" Value="" />
                        <asp:ListItem>Hatchback</asp:ListItem><asp:ListItem>Sedan</asp:ListItem><asp:ListItem>SUV</asp:ListItem><asp:ListItem>MUV</asp:ListItem><asp:ListItem>Luxury</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCarType" runat="server" ControlToValidate="ddlCarType" InitialValue="" ErrorMessage="Select a car type." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddCar" />
                </div>
                <div class="admin-field">
                    <label>Fuel Type</label>
                    <asp:DropDownList ID="ddlFuel" runat="server">
                        <asp:ListItem>Petrol</asp:ListItem><asp:ListItem>Diesel</asp:ListItem><asp:ListItem>CNG</asp:ListItem><asp:ListItem>Electric</asp:ListItem><asp:ListItem>Hybrid</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="admin-field">
                    <label>Transmission</label>
                    <asp:DropDownList ID="ddlTransmission" runat="server">
                        <asp:ListItem>Manual</asp:ListItem><asp:ListItem>Automatic</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="admin-field">
                    <label>Number of Seats</label>
                    <asp:DropDownList ID="ddlSeats" runat="server">
                        <asp:ListItem>4</asp:ListItem><asp:ListItem Selected="True">5</asp:ListItem><asp:ListItem>6</asp:ListItem><asp:ListItem>7</asp:ListItem><asp:ListItem>8</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="admin-field">
                    <label>Price Per Day (₹)</label>
                    <asp:TextBox ID="txtPrice" runat="server" TextMode="Number" placeholder="2500" />
                    <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="Enter the daily price." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddCar" />
                </div>
                <div class="admin-field">
                    <label>Car Image Path</label>
                    <asp:TextBox ID="txtImage" runat="server" placeholder="images/venue.png" />
                </div>
                <div class="admin-field">
                    <label>Initial Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem>Available</asp:ListItem><asp:ListItem>Maintenance</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <asp:Button ID="btnAddCar" runat="server" Text="Add Car (Demo)" CssClass="admin-primary-button" ValidationGroup="AddCar" OnClick="btnAddCar_Click" />
            <asp:Label ID="lblCarMessage" runat="server" CssClass="admin-form-message" />
            <p class="admin-demo-note">Demo only: this form validates your input but does not permanently save a car yet.</p>
        </section>
    </main>
</div>
</asp:Content>