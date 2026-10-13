
<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Payment - GujaratDrive</title>
    <link href="Content/CarRental.css" rel="stylesheet" />
</head>
<body>
<form id="paymentForm" runat="server">

    <div class="payment-page">

        <header class="topbar">
            <div class="brand">GujaratDrive</div>
            <button type="button" class="cancel" onclick="cancelBooking()">
                ✕ Cancel Booking
            </button>
        </header>

        <main class="payment-layout">

            <section class="payment-panel">
                <h2>Select Payment Method</h2>

                <!-- UPI -->
                <div class="payment-option" onclick="selectMethod('upi')">
                    <div class="option-heading">
                        <input type="radio" name="paymentMethod"
                               id="upiRadio" checked />
                        <label for="upiRadio">UPI (PhonePe / GPay)</label>
                    </div>

                    <p class="option-description">
                        Pay using your UPI app.
                    </p>

                    <div class="upi-area" onclick="event.stopPropagation()">
                        <input type="text" id="upiId"
                               placeholder="Enter UPI ID (e.g., name@okaxis)" />

                        <button type="button" class="verify-btn"
                                onclick="verifyUPI()">
                            Verify
                        </button>
                    </div>

                    <p id="upiMessage" class="message"></p>
                </div>

                <!-- Card -->
                <div class="payment-option" onclick="selectMethod('card')">
                    <div class="option-heading">
                        <input type="radio" name="paymentMethod"
                               id="cardRadio" />
                        <label for="cardRadio">Credit / Debit Card</label>
                    </div>

                    <p class="option-description">
                        Visa, MasterCard, RuPay accepted.
                    </p>
                </div>

                <!-- Pay at branch -->
                <div class="payment-option" onclick="selectMethod('branch')">
                    <div class="option-heading">
                        <input type="radio" name="paymentMethod"
                               id="branchRadio" />
                        <label for="branchRadio">
                            Pay at Branch (Cash/Card)
                        </label>
                    </div>

                    <p class="option-description">
                        Pay when you pick up the vehicle.
                    </p>
                </div>

                <div class="bottom-actions">
                    <button type="button" class="back-btn"
                            onclick="goBack()">
                        Back
                    </button>

                    <button type="button" class="pay-btn"
                            id="payButton" onclick="payNow()">
                        Pay ₹7,500 →
                    </button>
                </div>
            </section>

            <!-- Booking Summary -->
            <aside class="summary-panel">
                <h2>Booking Summary</h2>

                <img id="carImage" class="summary-image"
                     src="images/creta.png"
                     alt="Selected rental car" />

                <div class="car-name" id="carName">
                    Hyundai Creta
                </div>

                <div class="car-tags">
                    <span id="transmission">Automatic</span>
                    <span id="fuel">Diesel</span>
                    <span id="seats">5 Seats</span>
                </div>

                <div class="trip-details">
                    <div class="trip-label">PICK-UP</div>
                    <div class="trip-date" id="pickupDate">
                        Oct 24, 10:00 AM
                    </div>
                    <div class="trip-location" id="pickupLocation">
                        Ahmedabad Airport
                    </div>

                    <div class="trip-label">DROP-OFF</div>
                    <div class="trip-date" id="dropoffDate">
                        Oct 27, 10:00 AM
                    </div>
                    <div class="trip-location" id="dropoffLocation">
                        Ahmedabad Airport
                    </div>
                </div>

                <div class="rental-row">
                    <span>
                        Rental (<span id="rentalDays">3</span> Days)
                    </span>
                    <span id="rentalAmount">₹7,500</span>
                </div>

                <div class="total-row">
                    <span>Total Amount</span>
                    <span id="totalAmount">₹7,500</span>
                </div>
            </aside>

        </main>
    </div>

</form>

<script>
    // Read booking information from the URL.
    const params = new URLSearchParams(window.location.search);

    function getParam(key, fallback) {
        return params.get(key) || fallback;
    }

    const car = getParam("car", "Hyundai Creta");
    const rate = Math.max(
        0,
        Number(getParam("rate", "2500")) || 0
    );

    const pickup = getParam("pickup", "Ahmedabad Airport");
    const dropoff = getParam("dropoff", pickup);

    const pickupTime = getParam(
        "pickupDate", "2026-10-24T10:00"
    );

    const dropoffTime = getParam(
        "dropoffDate", "2026-10-27T10:00"
    );

    // Format dates for display.
    function formatDate(value) {
        const date = new Date(value);

        if (isNaN(date.getTime())) {
            return value;
        }

        return date.toLocaleString("en-IN", {
            month: "short",
            day: "2-digit",
            hour: "2-digit",
            minute: "2-digit",
            hour12: true
        });
    }

    // Calculate rental days using 24-hour periods.
    function calculateDays(start, end) {
        const startDate = new Date(start);
        const endDate = new Date(end);

        if (isNaN(startDate.getTime()) ||
            isNaN(endDate.getTime()) ||
            endDate <= startDate) {
            return 1;
        }

        const oneDay = 24 * 60 * 60 * 1000;

        return Math.max(
            1,
            Math.ceil((endDate - startDate) / oneDay)
        );
    }

    function formatRupees(amount) {
        return "₹" + amount.toLocaleString("en-IN");
    }

    // Calculate total amount.
    const days = calculateDays(pickupTime, dropoffTime);
    const total = rate * days;

    // Display booking information.
    document.getElementById("carName").textContent = car;
    document.getElementById("pickupLocation").textContent = pickup;
    document.getElementById("dropoffLocation").textContent = dropoff;

    document.getElementById("pickupDate").textContent =
        formatDate(pickupTime);

    document.getElementById("dropoffDate").textContent =
        formatDate(dropoffTime);

    document.getElementById("rentalDays").textContent = days;
    document.getElementById("rentalAmount").textContent =
        formatRupees(total);

    document.getElementById("totalAmount").textContent =
        formatRupees(total);

    document.getElementById("payButton").textContent =
        "Pay " + formatRupees(total) + " →";

    document.getElementById("transmission").textContent =
        getParam("transmission", "Automatic");

    document.getElementById("fuel").textContent =
        getParam("fuel", "Diesel");

    document.getElementById("seats").textContent =
        getParam("seats", "5 Seats");

    document.getElementById("carImage").src =
        getParam("image", "images/creta.png");

    // Select a payment method.
    function selectMethod(method) {
        document.getElementById("upiRadio").checked =
            method === "upi";

        document.getElementById("cardRadio").checked =
            method === "card";

        document.getElementById("branchRadio").checked =
            method === "branch";
    }

    // Demo-only UPI format check.
    function verifyUPI() {
        const upi = document.getElementById("upiId").value.trim();
        const message = document.getElementById("upiMessage");

        if (!/^[\w.-]+@[\w.-]+$/.test(upi)) {
            message.style.color = "#b91c1c";
            message.textContent = "Please enter a valid UPI ID.";
            return;
        }

        message.style.color = "#166534";
        message.textContent =
            "Demo only: UPI format accepted. No real verification occurred.";
    }

    // Demo payment action.

    function payNow() {
        const method = document.querySelector(
            'input[name="paymentMethod"]:checked'
        );

        if (!method) {
            alert("Please select a payment method.");
            return;
        }

        let paymentMethod = "";

        if (method.id === "upiRadio") {
            const upi = document.getElementById("upiId").value.trim();

            if (!/^[\w.-]+@[\w.-]+$/.test(upi)) {
                alert("Please enter a valid UPI ID.");
                return;
            }

            paymentMethod = "UPI (Demo)";
        }
        else if (method.id === "cardRadio") {
            paymentMethod = "Credit / Debit Card (Demo)";
        }
        else if (method.id === "branchRadio") {
            paymentMethod = "Pay at Branch";
        }

        const params = new URLSearchParams(window.location.search);

        params.set("paymentMethod", paymentMethod);
        params.set(
            "reference",
            "GD-DEMO-" + Date.now().toString().slice(-8)
        );

        window.location.href =
            "BookingConfirmation.aspx?" + params.toString();
    }

    function goBack() {
        if (document.referrer &&
            new URL(document.referrer).origin === window.location.origin) {
            window.history.back();
        }
        else {
            window.location.href = "Cars.aspx";
        }
    }

    function cancelBooking() {
        if (confirm("Are you sure you want to cancel this booking?")) {
            window.location.href = "Cars.aspx";
        }
    }
</script>

</body>
</html>