
<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Profile - GujaratDrive</title>
    <link href="Content/CarRental.css" rel="stylesheet" />
</head>
<body>
<form id="profileForm" runat="server">
<div class="customer-app">

    <aside class="customer-sidebar">
        <a href="UserDashboard.aspx" class="customer-logo">
            GujaratDrive
            <small>Premium Car Rentals</small>
        </a>

        <div class="customer-mini-profile">
            <div class="customer-avatar">RP</div>
            <div>
                <strong>Rajesh Patel</strong>
                <small>Premium Member</small>
            </div>
        </div>

        <nav class="customer-nav">
            <a class="customer-nav-link" href="UserDashboard.aspx">
                <span>▦</span> Dashboard
            </a>
            <a class="customer-nav-link" href="MyBookings.aspx">
                <span>▤</span> My Bookings
            </a>
            <a class="customer-nav-link" href="Cars.aspx">
                <span>♡</span> Favourite Cars
            </a>
            <a class="customer-nav-link active" href="UserProfile.aspx">
                <span>♙</span> Profile
            </a>
            <a class="customer-nav-link" href="Contact.aspx">
                <span>ⓘ</span> Help &amp; Support
            </a>
        </nav>

        <a href="Login.aspx" class="customer-logout">⇥ &nbsp; Logout</a>
    </aside>

    <main class="customer-main">

        <header class="customer-page-header">
            <div>
                <h1>My Profile</h1>
                <p>Manage your personal information and account settings.</p>
            </div>
        </header>

        <div class="customer-profile-layout">

            <section class="customer-profile-card">
                <h2>Personal Information</h2>

                <div class="customer-profile-person">
                    <div class="customer-avatar customer-large-avatar">RP</div>

                    <div class="customer-profile-fields">
                        <label for="profileName">Full Name</label>
                        <input id="profileName" type="text"
                               value="Rajesh Patel" />

                        <label for="profileEmail">Email Address</label>
                        <input id="profileEmail" type="email"
                               value="rajesh.patel@example.com" />

                        <label for="profilePhone">Phone Number</label>
                        <input id="profilePhone" type="tel"
                               value="+91 98765 43210" />
                    </div>
                </div>

                <h2 class="customer-profile-subheading">Billing Address</h2>

                <div class="customer-profile-fields">
                    <label for="profileAddress">Street Address</label>
                    <input id="profileAddress" type="text"
                           value="123 Signature Tower, SG Highway" />

                    <div class="customer-profile-field-row">
                        <div>
                            <label for="profileCity">City</label>
                            <input id="profileCity" type="text"
                                   value="Ahmedabad" />
                        </div>

                        <div>
                            <label for="profileState">State</label>
                            <select id="profileState">
                                <option selected>Gujarat</option>
                                <option>Maharashtra</option>
                                <option>Rajasthan</option>
                                <option>Madhya Pradesh</option>
                            </select>
                        </div>
                    </div>

                    <label for="profilePincode">ZIP / Postal Code</label>
                    <input id="profilePincode" type="text"
                           value="380015" />
                </div>

                <p id="profileMessage" class="customer-profile-message"
                   role="status"></p>

                <div class="customer-profile-actions">
                    <button type="button"
                            class="customer-outline-button"
                            onclick="resetProfile()">
                        Cancel
                    </button>

                    <button type="button"
                            class="customer-orange-button"
                            onclick="saveProfile()">
                        Save Changes
                    </button>
                </div>
            </section>

            <div class="customer-profile-right">

                <section class="customer-profile-card">
                    <div class="customer-profile-card-heading">
                        <h2>Verified Documents</h2>
                        <span class="customer-verified-icon">✓</span>
                    </div>

                    <div class="customer-document">
                        <span class="customer-document-icon">▤</span>
                        <div>
                            <strong>Driving License</strong>
                            <small>XX-01-XXXX-5678</small>
                        </div>
                        <span class="customer-document-status">Demo</span>
                    </div>

                    <p class="customer-document-note">
                        Document verification can be connected later.
                    </p>
                </section>

                <section class="customer-profile-card">
                    <h2>Security</h2>

                    <button type="button" class="customer-security-row"
                            onclick="alert('Password change will be connected to account authentication later.')">
                        <span>
                            <strong>Change Password</strong>
                            <small>Update your login credentials</small>
                        </span>
                        <span>›</span>
                    </button>

                    <div class="customer-security-row">
                        <span>
                            <strong>Two-Factor Authentication</strong>
                            <small>Add an extra layer of account security</small>
                        </span>
                        <label class="customer-switch">
                            <input type="checkbox" id="twoFactor" />
                            <span class="customer-switch-slider"></span>
                        </label>
                    </div>

                    <p class="customer-security-note">
                        Security settings are demonstration controls only.
                    </p>
                </section>

            </div>
        </div>

        <footer class="customer-main-footer">
            © GujaratDrive · Premium Car Rentals
        </footer>

    </main>
</div>
</form>

<script>
    const profileFields = [
        "profileName",
        "profileEmail",
        "profilePhone",
        "profileAddress",
        "profileCity",
        "profileState",
        "profilePincode"
    ];

    const originalProfile = {};

    function captureOriginalProfile() {
        profileFields.forEach(function (id) {
            originalProfile[id] = document.getElementById(id).value;
        });
    }

    function resetProfile() {
        profileFields.forEach(function (id) {
            document.getElementById(id).value = originalProfile[id];
        });

        document.getElementById("profileMessage").textContent =
            "Changes cancelled. Demo profile restored.";
    }

    function saveProfile() {
        const name = document.getElementById("profileName").value.trim();
        const email = document.getElementById("profileEmail").value.trim();

        if (!name || !email) {
            document.getElementById("profileMessage").textContent =
                "Please enter your name and email address.";
            return;
        }

        if (!document.getElementById("profileEmail").checkValidity()) {
            document.getElementById("profileMessage").textContent =
                "Please enter a valid email address.";
            return;
        }

        captureOriginalProfile();

        document.getElementById("profileMessage").textContent =
            "Demo profile updated on this page. Database saving is not connected yet.";
    }

    captureOriginalProfile();
</script>

</body>
</html>