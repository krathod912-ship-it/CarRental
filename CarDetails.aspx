
<%@ Page Title="Hyundai Creta Booking - GujaratDrive" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CarDetails.aspx.cs" Inherits="CarRental.CarDetails" %>

<asp:Content ID="CarDetailsContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="car-details-page">

        <a href="Cars.aspx" class="car-back-link">← Back to Cars</a>

        <div class="car-details-heading">
            <div>
                <span class="car-eyebrow">PREMIUM SUV</span>
                <h1>Hyundai Creta</h1>
                <p>2024 Model · Automatic · 5 Seats</p>
            </div>
            <div class="car-rating">★ 4.9 <span>(24 reviews)</span></div>
        </div>

        <div class="car-booking-layout">

            <!-- LEFT: CAR INFORMATION -->
            <section class="car-information">

                <div class="creta-image-card">
                    <img src="images/creta.png" alt="Hyundai Creta" />
                </div>

                <section class="details-panel">
                    <h2>Key Specifications</h2>

                    <div class="specification-grid">
                        <div class="specification-item">
                            <span>Transmission</span>
                            <strong>Automatic</strong>
                        </div>
                        <div class="specification-item">
                            <span>Fuel Type</span>
                            <strong>Diesel</strong>
                        </div>
                        <div class="specification-item">
                            <span>Seating</span>
                            <strong>5 Seats</strong>
                        </div>
                        <div class="specification-item">
                            <span>Category</span>
                            <strong>SUV</strong>
                        </div>
                    </div>

                    <h3>Features</h3>
                    <div class="feature-list">
                        <span>Air Conditioning</span>
                        <span>Bluetooth</span>
                        <span>Power Steering</span>
                        <span>Airbags</span>
                        <span>Rear Camera</span>
                    </div>
                </section>

                <section class="details-panel pickup-panel">
                    <h2>Pickup Location</h2>
                    <p>Choose the branch that is convenient for your journey.</p>

                    <div class="location-information">
                        <span class="location-pin">⌖</span>
                        <div>
                            <strong>GujaratDrive Pickup Branch</strong>
                            <p>Gujarat, India</p>
                        </div>
                    </div>

                    <div class="location-note">
                        Select your pickup and drop-off locations in the
                        booking form. These are demonstration locations for
                        the college project.
                    </div>
                </section>

            </section>

            <!-- RIGHT: BOOKING FORM -->
            <aside class="booking-card">

                <div class="booking-price">
                    <div>
                        <span class="price-label">Rental price</span>
                        <h2>₹2,500 <small>/ day</small></h2>
                    </div>
                    <span class="price-tag">Creta SUV</span>
                </div>

                <div class="booking-divider"></div>

                <h2 class="booking-section-title">Booking Details</h2>

                <!-- Trip Type -->
                <div class="trip-type-options">
                    <asp:RadioButton ID="rdoRoundTrip"
                        runat="server"
                        GroupName="TripType"
                        Text="Round Trip"
                        Checked="true" />

                    <asp:RadioButton ID="rdoOneWay"
                        runat="server"
                        GroupName="TripType"
                        Text="One Way" />
                </div>

                <!-- Pickup Location -->
                <div class="booking-field">
                    <label for="<%= ddlPickup.ClientID %>">
                        Pickup Location
                    </label>

                    <asp:DropDownList ID="ddlPickup"
                        runat="server"
                        CssClass="booking-input">
                        <asp:ListItem Text="Ahmedabad Airport" Value="Ahmedabad Airport" />
                        <asp:ListItem Text="Ahmedabad City Center" Value="Ahmedabad City Center" />
                        <asp:ListItem Text="Vadodara" Value="Vadodara" />
                        <asp:ListItem Text="Surat" Value="Surat" />
                        <asp:ListItem Text="Rajkot" Value="Rajkot" />
                        <asp:ListItem Text="Gandhinagar" Value="Gandhinagar" />
                        <asp:ListItem Text="Bhavnagar" Value="Bhavnagar" />
                        <asp:ListItem Text="Jamnagar" Value="Jamnagar" />
                        <asp:ListItem Text="Bhuj" Value="Bhuj" />
                    </asp:DropDownList>
                </div>

                <!-- Drop-off Location -->
                <div class="booking-field">
                    <label for="<%= ddlDropoff.ClientID %>">
                        Drop-off Location
                    </label>

                    <asp:DropDownList ID="ddlDropoff"
                        runat="server"
                        CssClass="booking-input">
                        <asp:ListItem Text="Ahmedabad Airport" Value="Ahmedabad Airport" />
                        <asp:ListItem Text="Ahmedabad City Center" Value="Ahmedabad City Center" />
                        <asp:ListItem Text="Vadodara" Value="Vadodara" />
                        <asp:ListItem Text="Surat" Value="Surat" />
                        <asp:ListItem Text="Rajkot" Value="Rajkot" />
                        <asp:ListItem Text="Gandhinagar" Value="Gandhinagar" />
                        <asp:ListItem Text="Bhavnagar" Value="Bhavnagar" />
                        <asp:ListItem Text="Jamnagar" Value="Jamnagar" />
                        <asp:ListItem Text="Bhuj" Value="Bhuj" />
                    </asp:DropDownList>
                </div>

                <!-- Pickup Date -->
                <div class="booking-field">
                    <label for="<%= txtPickupDate.ClientID %>">
                        Pickup Date
                    </label>

                    <asp:TextBox ID="txtPickupDate"
                        runat="server"
                        CssClass="booking-input"
                        TextMode="Date" />

                    <asp:RequiredFieldValidator
                        ID="rfvPickupDate"
                        runat="server"
                        ControlToValidate="txtPickupDate"
                        ErrorMessage="Please select a pickup date."
                        ValidationGroup="Booking"
                        CssClass="booking-validation"
                        Display="Dynamic" />
                </div>

                <!-- Pickup Time -->
                <div class="booking-field">
                    <label for="<%= txtPickupTime.ClientID %>">
                        Pickup Time
                    </label>

                    <asp:TextBox ID="txtPickupTime"
                        runat="server"
                        CssClass="booking-input"
                        TextMode="Time" />

                    <asp:RequiredFieldValidator
                        ID="rfvPickupTime"
                        runat="server"
                        ControlToValidate="txtPickupTime"
                        ErrorMessage="Please select a pickup time."
                        ValidationGroup="Booking"
                        CssClass="booking-validation"
                        Display="Dynamic" />
                </div>

                <!-- Return Date and Time -->
                <div id="returnFields">

                    <div class="booking-field">
                        <label for="<%= txtReturnDate.ClientID %>">
                            Return Date
                        </label>

                        <asp:TextBox ID="txtReturnDate"
                            runat="server"
                            CssClass="booking-input"
                            TextMode="Date" />

                        <asp:RequiredFieldValidator
                            ID="rfvReturnDate"
                            runat="server"
                            ControlToValidate="txtReturnDate"
                            ErrorMessage="Please select a return date."
                            ValidationGroup="Booking"
                            CssClass="booking-validation"
                            Display="Dynamic" />
                    </div>

                    <div class="booking-field">
                        <label for="<%= txtReturnTime.ClientID %>">
                            Return Time
                        </label>

                        <asp:TextBox ID="txtReturnTime"
                            runat="server"
                            CssClass="booking-input"
                            TextMode="Time" />

                        <asp:RequiredFieldValidator
                            ID="rfvReturnTime"
                            runat="server"
                            ControlToValidate="txtReturnTime"
                            ErrorMessage="Please select a return time."
                            ValidationGroup="Booking"
                            CssClass="booking-validation"
                            Display="Dynamic" />
                    </div>

                </div>

                <!-- Price Summary -->
                <div class="booking-total">
                    <span>Daily Rental Price</span>
                    <strong>₹2,500</strong>

                    <span>Estimated Total</span>
                    <strong id="estimatedTotal">₹2,500</strong>
                </div>

                <p class="booking-disclaimer">
                    The estimated total is calculated from the rental duration.
                </p>

                <!-- ASP.NET Validation Summary -->
                <asp:ValidationSummary
                    ID="vsBooking"
                    runat="server"
                    ValidationGroup="Booking"
                    CssClass="booking-validation-summary"
                    DisplayMode="BulletList"
                    HeaderText="Please correct the following:" />

                <!-- Continue Button -->
                <asp:Button ID="btnBookNow"
                    runat="server"
                    Text="Continue to Booking →"
                    CssClass="booking-submit"
                    ValidationGroup="Booking"
                    CausesValidation="true"
                    OnClientClick="return continueToPayment();"
                    OnClick="btnBookNow_Click" />

                <asp:Label ID="lblBookingMessage"
                    runat="server"
                    CssClass="booking-message" />

                <p class="booking-secure-note">
                    Your booking details will be reviewed before confirmation.
                </p>

            </aside>
        </div>
    </main>

    <script>
        (function () {

            var roundTrip = document.getElementById(
                '<%= rdoRoundTrip.ClientID %>'
            );

            var oneWay = document.getElementById(
                '<%= rdoOneWay.ClientID %>'
            );

            var returnFields = document.getElementById('returnFields');

            var pickupLocation = document.getElementById(
                '<%= ddlPickup.ClientID %>'
            );

            var dropoffLocation = document.getElementById(
                '<%= ddlDropoff.ClientID %>'
            );

            var pickupDate = document.getElementById(
                '<%= txtPickupDate.ClientID %>'
            );

            var pickupTime = document.getElementById(
                '<%= txtPickupTime.ClientID %>'
            );

            var returnDate = document.getElementById(
                '<%= txtReturnDate.ClientID %>'
            );

            var returnTime = document.getElementById(
                '<%= txtReturnTime.ClientID %>'
            );

            var estimatedTotal = document.getElementById('estimatedTotal');
            var dailyPrice = 2500;

            function makeDateTime(date, time) {
                return new Date(date + 'T' + time);
            }

            function formatDate(date) {
                var year = date.getFullYear();
                var month = String(date.getMonth() + 1).padStart(2, '0');
                var day = String(date.getDate()).padStart(2, '0');

                return year + '-' + month + '-' + day;
            }

            function getTodayString() {
                return formatDate(new Date());
            }

            function getRentalDays(start, end) {
                var millisecondsPerDay = 24 * 60 * 60 * 1000;

                return Math.max(
                    1,
                    Math.ceil((end - start) / millisecondsPerDay)
                );
            }

            function formatRupees(amount) {
                return '₹' + amount.toLocaleString('en-IN');
            }

            function updateReturnDateMinimum() {
                if (!pickupDate.value) {
                    returnDate.min = getTodayString();
                    return;
                }

                var today = getTodayString();
                var minimumDate = pickupDate.value;

                // Pickup today means return must be tomorrow or later.
                if (pickupDate.value === today) {
                    var tomorrow = new Date();
                    tomorrow.setDate(tomorrow.getDate() + 1);
                    minimumDate = formatDate(tomorrow);
                }

                returnDate.min = minimumDate;

                // Remove a return date that is no longer allowed.
                if (returnDate.value && returnDate.value < minimumDate) {
                    returnDate.value = '';
                    returnTime.value = '';
                }
            }

            function updateEstimatedTotal() {
                if (!pickupDate.value || !pickupTime.value) {
                    estimatedTotal.textContent = 'Select pickup date';
                    return;
                }

                var start = makeDateTime(
                    pickupDate.value,
                    pickupTime.value
                );

                if (isNaN(start.getTime())) {
                    estimatedTotal.textContent = 'Check pickup details';
                    return;
                }

                if (oneWay.checked) {
                    estimatedTotal.textContent = formatRupees(dailyPrice);
                    return;
                }

                if (!returnDate.value || !returnTime.value) {
                    estimatedTotal.textContent = 'Select return date';
                    return;
                }

                var end = makeDateTime(
                    returnDate.value,
                    returnTime.value
                );

                if (isNaN(end.getTime()) || end <= start) {
                    estimatedTotal.textContent = 'Check return date';
                    return;
                }

                var days = getRentalDays(start, end);
                estimatedTotal.textContent = formatRupees(days * dailyPrice);
            }

            function updateTripType() {
                returnFields.style.display =
                    oneWay.checked ? 'none' : 'block';

                // Disable return-field validators for one-way trips.
                if (typeof (ValidatorEnable) === 'function') {
                    ValidatorEnable(
                        document.getElementById(
                            '<%= rfvReturnDate.ClientID %>'
                        ),
                        !oneWay.checked
                    );

                    ValidatorEnable(
                        document.getElementById(
                            '<%= rfvReturnTime.ClientID %>'
                        ),
                        !oneWay.checked
                    );
                }

                updateReturnDateMinimum();
                updateEstimatedTotal();
            }

            roundTrip.addEventListener('change', updateTripType);
            oneWay.addEventListener('change', updateTripType);

            pickupDate.addEventListener('change', function () {
                updateReturnDateMinimum();
                updateEstimatedTotal();
            });

            pickupTime.addEventListener('change', updateEstimatedTotal);
            returnDate.addEventListener('change', updateEstimatedTotal);
            returnTime.addEventListener('change', updateEstimatedTotal);

            // Client-side checks. The C# handler validates again on the server.
            window.continueToPayment = function () {

                if (!pickupDate.value || !pickupTime.value) {
                    return true;
                }

                var start = makeDateTime(
                    pickupDate.value,
                    pickupTime.value
                );

                if (isNaN(start.getTime())) {
                    alert('Please select a valid pickup date and time.');
                    return false;
                }

                if (start < new Date()) {
                    alert('Pickup date and time cannot be in the past.');
                    return false;
                }

                if (oneWay.checked) {
                    if (pickupLocation.value === dropoffLocation.value) {
                        alert('For a one-way trip, choose a different drop-off location.');
                        return false;
                    }

                    return true;
                }

                if (!returnDate.value || !returnTime.value) {
                    return true;
                }

                updateReturnDateMinimum();

                if (returnDate.value < returnDate.min) {
                    alert('Please select an allowed return date.');
                    return false;
                }

                var end = makeDateTime(
                    returnDate.value,
                    returnTime.value
                );

                if (isNaN(end.getTime()) || end <= start) {
                    alert('Return date and time must be after pickup.');
                    return false;
                }

                return true;
            };

            updateTripType();

        })();
    </script>

</asp:Content>