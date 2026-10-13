
<%@ Page Title="GujaratDrive - Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CarRental.Login" %>

<asp:Content ID="LoginContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="login-page">

        <div class="login-left">
            <a href="Default.aspx" class="login-logo">GujaratDrive</a>

            <div class="login-message">
                <span class="login-tagline">YOUR JOURNEY, YOUR WAY</span>
                <h1>Experience Gujarat,<br />Elevated.</h1>

                <p>
                    Premium car rentals for your journey across Gujarat.
                    Discover comfort, freedom, and reliability with GujaratDrive.
                </p>

                <div class="login-benefits">
                    <span>✓ Reliable vehicles</span>
                    <span>✓ Transparent pricing</span>
                    <span>✓ Easy booking</span>
                </div>
            </div>

            <p class="login-copyright">
                © 2026 GujaratDrive. All rights reserved.
            </p>
        </div>

        <div class="login-right">
            <div class="login-card">

                <div class="login-tabs">
                    <button type="button" class="login-tab active"
                        onclick="showLogin('customer', this)">Customer</button>

                    <button type="button" class="login-tab"
                        onclick="showLogin('branch', this)">Branch Staff</button>

                    <button type="button" class="login-tab"
                        onclick="showLogin('admin', this)">Admin Portal</button>
                </div>

                <div id="login-heading">
                    <h2>Welcome back</h2>
                    <p>Sign in to continue your journey.</p>
                </div>

                <div class="login-form">

                    <asp:Label ID="lblEmailTitle" runat="server"
                        AssociatedControlID="txtLoginEmail"
                        Text="Email address" />

                    <asp:TextBox ID="txtLoginEmail" runat="server"
                        ClientIDMode="Static"
                        TextMode="Email"
                        CssClass="login-input"
                        placeholder="Enter your email" />

                    <asp:RequiredFieldValidator
                        ID="rfvLoginEmail"
                        runat="server"
                        ControlToValidate="txtLoginEmail"
                        ValidationGroup="LoginValidation"
                        ErrorMessage="Email address is required."
                        ForeColor="Red"
                        Display="Dynamic"
                        CssClass="login-validation" />

                    <asp:RegularExpressionValidator
                        ID="revLoginEmail"
                        runat="server"
                        ControlToValidate="txtLoginEmail"
                        ValidationGroup="LoginValidation"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Please enter a valid email address."
                        ForeColor="Red"
                        Display="Dynamic"
                        CssClass="login-validation" />

                    <asp:Label ID="lblPasswordTitle" runat="server"
                        AssociatedControlID="txtLoginPassword"
                        Text="Password" />

                    <asp:TextBox ID="txtLoginPassword" runat="server"
                        ClientIDMode="Static"
                        TextMode="Password"
                        CssClass="login-input"
                        placeholder="Enter your password" />

                    <asp:RequiredFieldValidator
                        ID="rfvLoginPassword"
                        runat="server"
                        ControlToValidate="txtLoginPassword"
                        ValidationGroup="LoginValidation"
                        ErrorMessage="Password is required."
                        ForeColor="Red"
                        Display="Dynamic"
                        CssClass="login-validation" />

                    <div class="login-options" id="customer-options">
                        <label class="remember-option">
                            <input type="checkbox" />
                            Remember me
                        </label>

                        <a href="#" class="forgot-link">Forgot password?</a>
                    </div>

                    <asp:Button ID="btnSignIn" runat="server"
                        Text="Sign In"
                        CssClass="sign-in-button"
                        ValidationGroup="LoginValidation"
                        CausesValidation="true"
                        OnClick="btnSignIn_Click" />

                    <asp:ValidationSummary ID="vsLogin" runat="server"
                        ValidationGroup="LoginValidation"
                        ForeColor="Red"
                        DisplayMode="BulletList"
                        HeaderText="Please correct the following:"
                        CssClass="login-validation-summary" />

                    <asp:Label ID="lblLoginMessage" runat="server"
                        EnableViewState="false" />

                </div>

                <div class="register-prompt" id="register-prompt">
                    New to GujaratDrive?
                    <a href="Register.aspx">Create an account</a>
                </div>

                <div class="portal-prompt" id="portal-prompt" style="display:none;">
                    Authorized staff only. Use your assigned portal credentials.
                </div>

                <div class="login-bottom-links">
                    <a href="Default.aspx">Back to Home</a>
                    <span>•</span>
                    <a href="Register.aspx">Register</a>
                </div>

            </div>
        </div>

    </div>

    <script>
        function showLogin(type, selectedTab) {
            var tabs = document.querySelectorAll(".login-tab");

            tabs.forEach(function (tab) {
                tab.classList.remove("active");
            });

            selectedTab.classList.add("active");

            var heading = document.getElementById("login-heading");
            var customerOptions = document.getElementById("customer-options");
            var registerPrompt = document.getElementById("register-prompt");
            var portalPrompt = document.getElementById("portal-prompt");

            if (type === "customer") {
                heading.innerHTML =
                    "<h2>Welcome back</h2><p>Sign in to continue your journey.</p>";

                customerOptions.style.display = "flex";
                registerPrompt.style.display = "block";
                portalPrompt.style.display = "none";
            }
            else if (type === "branch") {
                heading.innerHTML =
                    "<h2>Branch Staff Login</h2><p>Access your branch workspace.</p>";

                customerOptions.style.display = "none";
                registerPrompt.style.display = "none";
                portalPrompt.style.display = "block";
            }
            else {
                heading.innerHTML =
                    "<h2>Administrator Login</h2><p>Manage GujaratDrive operations.</p>";

                customerOptions.style.display = "none";
                registerPrompt.style.display = "none";
                portalPrompt.style.display = "block";
            }
        }
    </script>

</asp:Content>