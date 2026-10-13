
<%@ Page Title="Register - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CarRental.Register" %>

<asp:Content ID="RegisterContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="register-page">

        <div class="register-card">

            <div class="register-heading">
                <h1>GujaratDrive</h1>
                <p>Create your premium account to start booking.</p>
            </div>

            <asp:Label ID="lblMessage" runat="server"
                CssClass="register-message" EnableViewState="false" />

            <div class="register-field">
                <label for="txtFullName">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server"
                    CssClass="register-input"
                    placeholder="John Doe" />
            </div>

            <div class="register-field">
                <label for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="register-input"
                    TextMode="Email"
                    placeholder="john@example.com" />
            </div>

            <div class="register-field">
                <label for="txtPhone">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server"
                    CssClass="register-input"
                    TextMode="Phone"
                    placeholder="+91 98765 43210" />
            </div>

            <div class="register-password-row">

                <div class="register-field">
                    <label for="txtPassword">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server"
                        CssClass="register-input"
                        TextMode="Password"
                        placeholder="Enter password" />
                </div>

                <div class="register-field">
                    <label for="txtConfirmPassword">Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server"
                        CssClass="register-input"
                        TextMode="Password"
                        placeholder="Confirm password" />
                </div>

            </div>

            <div class="register-terms">
                <asp:CheckBox ID="chkTerms" runat="server" />
                <span>
                    I agree to the
                    <a href="#">Terms of Service</a> and
                    <a href="#">Privacy Policy</a>.
                </span>
            </div>

            <asp:Button ID="btnCreateAccount" runat="server"
                Text="Create My Account →"
                CssClass="register-submit"
                OnClick="btnCreateAccount_Click" />

            <div class="register-login-link">
                Already have an account?
                <a href="Login.aspx">Login</a>
            </div>

        </div>

    </section>
        
</asp:Content>

