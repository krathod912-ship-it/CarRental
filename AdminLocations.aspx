
<%@ Page Title="Manage Locations - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLocations.aspx.cs" Inherits="CarRental.AdminLocations" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-layout">
    <aside class="admin-sidebar">
        <h3>GujaratDrive</h3><small>ADMIN PANEL</small>
        <a class="admin-nav" href="AdminDashboard.aspx">Dashboard</a>
        <a class="admin-nav" href="AdminCars.aspx">Cars</a>
        <a class="admin-nav active" href="AdminLocations.aspx">Locations</a>
        <a class="admin-nav" href="AdminBookings.aspx">Bookings</a>
        <a class="admin-nav" href="AdminUsers.aspx">Users</a>
        <a class="admin-nav" href="AdminPayments.aspx">Payments</a>
        <a class="admin-nav" href="AdminReviews.aspx">Reviews</a>
        <a class="admin-logout" href="Login.aspx">↪ Logout</a>
    </aside>

    <main class="admin-content">
        <div class="admin-topbar">
            <div><h2>Location Management</h2><p>Manage GujaratDrive pickup and drop-off branches.</p></div>
        </div>

        <div class="admin-stat-grid">
            <div class="admin-stat"><span>Total Branches</span><h2>6</h2><small>Across Gujarat</small></div>
            <div class="admin-stat"><span>Active Branches</span><h2>5</h2><small>Available for booking</small></div>
            <div class="admin-stat"><span>Inactive Branches</span><h2>1</h2><small>Temporarily unavailable</small></div>
        </div>

        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Existing Branches</h3></div>
            <div class="admin-location-grid">
                <div class="admin-location-card">
                    <div class="location-card-top"><h3>Surat</h3><span class="admin-status status-green">Active</span></div>
                    <p><strong>Kathargam Branch</strong></p>
                    <p>Pickup and return services</p>
                    <small>Branch ID: BR-001</small>
                </div>
                <div class="admin-location-card">
                    <div class="location-card-top"><h3>Ahmedabad</h3><span class="admin-status status-green">Active</span></div>
                    <p><strong>Ahmedabad City Branch</strong></p>
                    <p>Pickup and return services</p>
                    <small>Branch ID: BR-002</small>
                </div>
                <div class="admin-location-card">
                    <div class="location-card-top"><h3>Vadodara</h3><span class="admin-status status-green">Active</span></div>
                    <p><strong>Central Branch</strong></p>
                    <p>Pickup and return services</p>
                    <small>Branch ID: BR-003</small>
                </div>
                <div class="admin-location-card">
                    <div class="location-card-top"><h3>Rajkot</h3><span class="admin-status status-green">Active</span></div>
                    <p><strong>Rajkot City Branch</strong></p>
                    <p>Pickup and return services</p>
                    <small>Branch ID: BR-004</small>
                </div>
                <div class="admin-location-card">
                    <div class="location-card-top"><h3>Bhavnagar</h3><span class="admin-status status-orange">Inactive</span></div>
                    <p><strong>Bhavnagar Branch</strong></p>
                    <p>Currently unavailable</p>
                    <small>Branch ID: BR-005</small>
                </div>
            </div>
        </section>

        <section class="admin-panel">
            <div class="admin-panel-heading"><h3>Add New Branch</h3></div>
            <div class="admin-form-grid">
                <div class="admin-field">
                    <label>Branch Name</label>
                    <asp:TextBox ID="txtBranchName" runat="server" placeholder="e.g. Gandhinagar Branch" />
                    <asp:RequiredFieldValidator ID="rfvBranchName" runat="server" ControlToValidate="txtBranchName" ErrorMessage="Enter a branch name." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddBranch" />
                </div>
                <div class="admin-field">
                    <label>City</label>
                    <asp:DropDownList ID="ddlCity" runat="server">
                        <asp:ListItem Text="Select city" Value="" />
                        <asp:ListItem>Ahmedabad</asp:ListItem>
                        <asp:ListItem>Surat</asp:ListItem>
                        <asp:ListItem>Vadodara</asp:ListItem>
                        <asp:ListItem>Rajkot</asp:ListItem>
                        <asp:ListItem>Gandhinagar</asp:ListItem>
                        <asp:ListItem>Bhavnagar</asp:ListItem>
                        <asp:ListItem>Jamnagar</asp:ListItem>
                        <asp:ListItem>Bhuj</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="ddlCity" InitialValue="" ErrorMessage="Select a city." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddBranch" />
                </div>
                <div class="admin-field admin-field-full">
                    <label>Full Branch Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" placeholder="Enter complete address" />
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Enter the branch address." CssClass="admin-error" Display="Dynamic" ValidationGroup="AddBranch" />
                </div>
                <div class="admin-field">
                    <label>Contact Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" placeholder="Branch contact number" />
                </div>
                <div class="admin-field">
                    <label>Branch Status</label>
                    <asp:DropDownList ID="ddlBranchStatus" runat="server">
                        <asp:ListItem>Active</asp:ListItem>
                        <asp:ListItem>Inactive</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <asp:Button ID="btnAddBranch" runat="server" Text="Add Branch (Demo)" CssClass="admin-primary-button" ValidationGroup="AddBranch" OnClick="btnAddBranch_Click" />
            <asp:Label ID="lblBranchMessage" runat="server" CssClass="admin-form-message" />
            <p class="admin-demo-note">Demo only: branch details are validated but not saved permanently until database integration.</p>
        </section>
    </main>
</div>
</asp:Content>